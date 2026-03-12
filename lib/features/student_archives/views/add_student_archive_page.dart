import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:univsystem/Core/Network/dio_client.dart';
import 'package:univsystem/features/DownloadSubjects/cubit/download_subjects_state.dart';
import 'package:univsystem/features/student_archives/widgets/operation_type_dropdown.dart';

// البحث
import '../../DownloadSubjects/widgets/step_student.dart';
import '../../DownloadSubjects/cubit/download_subjects_cubit.dart';
import '../../DownloadSubjects/data/services/download_subjects_api_service.dart';
import '../../Students/data/services/students_api_service.dart';

// الأرشفة
import '../cubit/student_archives_cubit.dart';
import '../cubit/student_archives_state.dart';
import '../data/services/student_archives_api_service.dart';

class AddStudentArchivePage extends StatelessWidget {
  const AddStudentArchivePage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => DownloadSubjectsCubit(
            DownloadSubjectsApiService(DioClient.create()),
            StudentsApiService(DioClient.create()),
          ),
        ),
        BlocProvider(
          create: (_) => StudentArchivesCubit(
            StudentArchivesApiService(DioClient.create()),
          )..loadOperationTypes(),
        ),
      ],
      child: const _View(),
    );
  }
}

class _View extends StatelessWidget {
  const _View();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('إضافة قيد')),

      /// 🔥 Listener فقط للنتائج
      body: BlocListener<StudentArchivesCubit, StudentArchivesState>(
        listener: (context, state) {
          if (state is StudentArchiveSaved) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('تم حفظ القيد بنجاح'),
                backgroundColor: Colors.green,
              ),
            );

            Navigator.of(context).pop();
          }

          if (state is StudentArchivesError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.red,
              ),
            );
          }
        },

        /// 🔥 أهم تعديل هنا
        child: BlocBuilder<DownloadSubjectsCubit, DownloadSubjectsState>(
          builder: (context, searchState) {
            final searchCubit = context.read<DownloadSubjectsCubit>();

            return BlocBuilder<StudentArchivesCubit, StudentArchivesState>(
              builder: (context, archiveState) {
                final archiveCubit = context.read<StudentArchivesCubit>();

                /// 🔥 الشرط النهائي الصحيح
                final canSave =
                    searchCubit.student != null &&
                    searchCubit.studentConfirmed &&
                    archiveCubit.selectedOperationType != null;

                return Padding(
                  padding: const EdgeInsets.all(24),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        /// 🔍 البحث عن الطالب
                        const StepStudent(),

                        const SizedBox(height: 24),

                        /// 🗂️ اختيار نوع القيد
                        OperationTypeDropdown(
                          value: archiveCubit.selectedOperationType,
                          includeAll: false,
                          onChanged: (type) {
                            if (type != null) {
                              context
                                  .read<StudentArchivesCubit>()
                                  .setOperationType(type);
                            }
                          },
                        ),

                        const SizedBox(height: 24),

                        /// 💾 زر الحفظ
                        Align(
                          alignment: Alignment.centerRight,
                          child: ElevatedButton.icon(
                            icon: const Icon(Icons.save),
                            label: const Text('حفظ القيد'),
                            onPressed: canSave
                                ? () {
                                    archiveCubit.saveArchive(
                                      studentId: searchCubit.student!.studentId,
                                    );
                                  }
                                : null,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
