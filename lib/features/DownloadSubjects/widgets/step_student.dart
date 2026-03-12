import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/download_subjects_cubit.dart';
import '../cubit/download_subjects_state.dart';

class StepStudent extends StatefulWidget {
  const StepStudent({super.key});

  @override
  State<StepStudent> createState() => _StepStudentState();
}

class _StepStudentState extends State<StepStudent> {
  final controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DownloadSubjectsCubit, DownloadSubjectsState>(
      builder: (context, state) {
        final cubit = context.watch<DownloadSubjectsCubit>();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'ابحث عن الطالب بالرقم الجامعي أو الاسم الكامل',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 12),

            TextField(
              controller: controller,
              textInputAction: TextInputAction.search, // يخلي زر الكيبورد "بحث"
              onSubmitted: (value) {
                final q = value.trim();
                if (q.isNotEmpty) {
                  final cubit = context.read<DownloadSubjectsCubit>();
                  cubit.resetStudent();
                  cubit.searchStudent(q);
                }
              },
              decoration: InputDecoration(
                hintText: 'الرقم الجامعي أو الاسم الكامل',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: () {
                    final q = controller.text.trim();
                    if (q.isNotEmpty) {
                      context.read<DownloadSubjectsCubit>()
                        ..resetStudent()
                        ..searchStudent(q);
                    }
                  },
                ),
                filled: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 16),

            if (state is DownloadSubjectsLoading)
              const Center(child: CircularProgressIndicator()),

            if (state is DownloadSubjectsError)
              Text(state.message, style: const TextStyle(color: Colors.red)),

            if (cubit.student != null)
              Card(
                margin: const EdgeInsets.only(top: 12),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _row('الاسم الكامل', cubit.student!.fullName),
                      _row('الرقم الجامعي', cubit.student!.universityNumber),
                      _row(
                        'الرقم الوزاري',
                        cubit.student!.ministerialNumber ?? '-',
                      ),
                      _row('الحالة', cubit.student!.status.toString()),

                      const SizedBox(height: 16),

                      if (!cubit.studentConfirmed)
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed: cubit.confirmStudent,
                            icon: const Icon(Icons.check),
                            label: const Text('تأكيد الطالب'),
                          ),
                        ),

                      if (cubit.studentConfirmed)
                        const Row(
                          children: [
                            Icon(Icons.check_circle, color: Colors.green),
                            SizedBox(width: 8),
                            Text(
                              'تم تأكيد الطالب',
                              style: TextStyle(color: Colors.green),
                            ),
                          ],
                        ),
                    ],
                  ),
                ),
              ),

            if (!cubit.canGoNextFromStudentStep)
              const Padding(
                padding: EdgeInsets.only(top: 8),
                child: Text(
                  'يرجى تأكيد الطالب للمتابعة',
                  style: TextStyle(color: Colors.grey),
                ),
              ),
          ],
        );
      },
    );
  }

  Widget _row(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          Text('$label: ', style: const TextStyle(fontWeight: FontWeight.w600)),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}
