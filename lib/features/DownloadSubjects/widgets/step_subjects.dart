import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:univsystem/features/DownloadSubjects/cubit/download_subjects_state.dart';
import '../cubit/download_subjects_cubit.dart';

class StepSubjects extends StatelessWidget {
  const StepSubjects({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DownloadSubjectsCubit, DownloadSubjectsState>(
      builder: (context, state) {
        final cubit = context.read<DownloadSubjectsCubit>();

        if (cubit.selectedSection == null ||
            cubit.selectedYear == null ||
            cubit.selectedSemester == null) {
          return const Text('اختر القسم والسنة والفصل أولاً');
        }

        if (state is DownloadSubjectsLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state is SubjectsLoaded) {
          if (state.subjects.isEmpty) {
            return const Text('لا توجد مواد');
          }

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ...state.subjects.map((subject) {
                final selected = cubit.selectedSubjects.any(
                  (s) => s.subjectId == subject.subjectId,
                );

                return CheckboxListTile(
                  title: Text(subject.name),
                  value: selected,
                  onChanged: (_) => cubit.toggleSubject(subject),
                );
              }),
              const SizedBox(height: 8),
              Text('عدد المواد المختارة: ${cubit.selectedSubjects.length} / 2'),
            ],
          );
        }

        if (state is DownloadSubjectsError) {
          return Text(state.message, style: const TextStyle(color: Colors.red));
        }

        return const SizedBox.shrink();
      },
    );
  }
}
