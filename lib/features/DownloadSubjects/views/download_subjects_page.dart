import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:univsystem/Core/Network/dio_client.dart';
import 'package:univsystem/features/DownloadSubjects/cubit/download_subjects_state.dart';
import 'package:univsystem/features/DownloadSubjects/data/models/request_form_view_model.dart';
import 'package:univsystem/features/DownloadSubjects/widgets/step-request-form.dart';
import 'package:univsystem/features/Students/data/services/students_api_service.dart';

// DownloadSubjects
import '../cubit/download_subjects_cubit.dart';
import '../data/services/download_subjects_api_service.dart';
import '../widgets/step_student.dart';
import '../widgets/step_section.dart';
import '../widgets/step_year.dart';
import '../widgets/step_semester.dart';
import '../widgets/step_subjects.dart';

// Master-data
import 'package:univsystem/features/Master-data/sections/cubit/sections_cubit.dart';
import 'package:univsystem/features/Master-data/years/cubit/years_cubit.dart';

class DownloadSubjectsPage extends StatefulWidget {
  const DownloadSubjectsPage({super.key});

  @override
  State<DownloadSubjectsPage> createState() => _DownloadSubjectsPageState();
}

class _DownloadSubjectsPageState extends State<DownloadSubjectsPage> {
  int currentStep = 0; // 0: البيانات, 1: الطلب

  @override
  void initState() {
    super.initState();

    // تحميل الأقسام والسنوات مرة واحدة (بدون استدعاء داخل build)
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      context.read<SectionsCubit>().loadSections();
      context.read<YearsCubit>().loadYears();
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => DownloadSubjectsCubit(
        DownloadSubjectsApiService(DioClient.create()),
        StudentsApiService(DioClient.create()),
      ),
      child: BlocListener<DownloadSubjectsCubit, DownloadSubjectsState>(
        listener: (context, state) {
          if (state is DownloadSubjectsSuccess) {
            setState(() => currentStep = 0);
            context.read<DownloadSubjectsCubit>().resetAll();

            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('تم تسجيل طلب الطالب بنجاح'),
                backgroundColor: Colors.green,
              ),
            );
          }

          if (state is DownloadSubjectsError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        child: BlocBuilder<DownloadSubjectsCubit, DownloadSubjectsState>(
          builder: (context, state) {
            final cubit = context.read<DownloadSubjectsCubit>();

            // تجهيز بيانات الفورم للطلب
            RequestFormViewModel? formData;
            if (cubit.student != null &&
                cubit.selectedSection != null &&
                cubit.selectedYear != null &&
                cubit.selectedSemester != null) {
              formData = RequestFormViewModel(
                fullName: cubit.student!.fullName,
                universityNumber: cubit.student!.universityNumber,
                birthDate: cubit.student!.birthDate,
                fatherName: cubit.student!.fatherName,
                motherName: cubit.student!.motherName,
                sectionName: cubit.selectedSection!.name,
                yearName: cubit.selectedYear!.name,
                semesterName: cubit.selectedSemester!.name,
                selectedSubjects: cubit.selectedSubjects
                    .map((e) => e.name)
                    .toList(),
              );
            }

            // شرط الانتقال للطلب (لازم كلشي جاهز + اختيار مادتين)
            final canGoToRequest =
                cubit.canGoNextFromStudentStep &&
                cubit.selectedSection != null &&
                cubit.selectedYear != null &&
                cubit.selectedSemester != null &&
                cubit.selectedSubjects.isNotEmpty;

            // شرط الإرسال
            final canSubmit =
                formData != null && cubit.selectedSubjects.isNotEmpty;
            return Padding(
              padding: const EdgeInsets.all(24),
              child: Stepper(
                type: StepperType.horizontal,
                currentStep: currentStep,

                controlsBuilder: (context, details) {
                  return Row(
                    children: [
                      ElevatedButton(
                        onPressed: () async {
                          if (currentStep == 0) {
                            if (!canGoToRequest) return;
                            setState(() => currentStep = 1);
                            return;
                          }

                          // currentStep == 1
                          if (!canSubmit) return;
                          await context
                              .read<DownloadSubjectsCubit>()
                              .submitRequest();
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 12,
                          ),
                        ),
                        child: Text(
                          currentStep == 0 ? 'عرض الطلب' : 'إرسال الطلب',
                        ),
                      ),
                      const SizedBox(width: 12),

                      if (currentStep == 1)
                        TextButton(
                          onPressed: () => setState(() => currentStep = 0),
                          child: const Text('رجوع'),
                        ),
                    ],
                  );
                },

                onStepContinue: null,
                onStepCancel: null,

                steps: [
                  Step(
                    title: Text(
                      'البيانات',
                      style: TextStyle(
                        color: currentStep == 0 ? Colors.blue : Colors.green,
                        fontWeight: currentStep == 0
                            ? FontWeight.bold
                            : FontWeight.normal,
                      ),
                    ),
                    isActive: currentStep == 0,
                    state: currentStep > 0
                        ? StepState.complete
                        : StepState.editing,
                    content: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: const [
                        StepStudent(),
                        SizedBox(height: 20),
                        StepSection(),
                        SizedBox(height: 20),
                        StepYear(),
                        SizedBox(height: 20),
                        StepSemester(),
                        SizedBox(height: 20),
                        StepSubjects(),
                      ],
                    ),
                  ),

                  Step(
                    title: Text(
                      'الطلب',
                      style: TextStyle(
                        color: currentStep == 1 ? Colors.blue : Colors.grey,
                        fontWeight: currentStep == 1
                            ? FontWeight.bold
                            : FontWeight.normal,
                      ),
                    ),
                    isActive: currentStep == 1,
                    state: currentStep == 1
                        ? StepState.editing
                        : StepState.indexed,
                    content: formData == null
                        ? const Text('أكمل البيانات أولاً لاستخراج الطلب.')
                        : StepRequestForm(data: formData),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
