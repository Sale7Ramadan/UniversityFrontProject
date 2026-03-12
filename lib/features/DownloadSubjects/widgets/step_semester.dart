import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:univsystem/features/DownloadSubjects/cubit/download_subjects_state.dart';
import '../cubit/download_subjects_cubit.dart';

class StepSemester extends StatelessWidget {
  const StepSemester({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.watch<DownloadSubjectsCubit>();

    if (cubit.selectedYear == null) {
      return const Text('يرجى اختيار السنة أولاً');
    }

    return BlocBuilder<DownloadSubjectsCubit, DownloadSubjectsState>(
      builder: (context, state) {
        if (state is DownloadSubjectsLoading && cubit.semesters.isEmpty) {
          return const CircularProgressIndicator();
        }

        if (cubit.semesters.isEmpty) {
          cubit.loadSemesters();
          return const CircularProgressIndicator();
        }

        return DropdownButtonFormField<int>(
          decoration: const InputDecoration(
            labelText: 'اختر الفصل',
            filled: true,
          ),
          value: cubit.selectedSemester?.id,
          items: cubit.semesters
              .map(
                (s) => DropdownMenuItem<int>(value: s.id, child: Text(s.name)),
              )
              .toList(),
          onChanged: (value) {
            if (value != null) {
              final semester = cubit.semesters.firstWhere((e) => e.id == value);
              cubit.selectSemester(semester);
            }
          },
        );
      },
    );
  }
}
