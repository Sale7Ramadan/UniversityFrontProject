import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:univsystem/features/Master-data/years/cubit/years_cubit.dart';
import 'package:univsystem/features/Master-data/years/cubit/years_state.dart';
import '../cubit/download_subjects_cubit.dart';

class StepYear extends StatelessWidget {
  const StepYear({super.key});

  @override
  Widget build(BuildContext context) {
    final downloadCubit = context.watch<DownloadSubjectsCubit>();

    return BlocBuilder<YearsCubit, YearsState>(
      builder: (context, state) {
        if (state is YearsLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state is YearsLoaded) {
          return DropdownButtonFormField<int>(
            decoration: const InputDecoration(
              labelText: 'اختر السنة',
              filled: true,
            ),
            value: downloadCubit.selectedYear?.id,
            items: state.years
                .map(
                  (y) =>
                      DropdownMenuItem<int>(value: y.id, child: Text(y.name)),
                )
                .toList(),
            onChanged: (value) {
              if (value != null) {
                final year = state.years.firstWhere((y) => y.id == value);
                downloadCubit.selectYear(year);
              }
            },
          );
        }

        if (state is YearsError) {
          return Text(state.message, style: const TextStyle(color: Colors.red));
        }

        return const SizedBox.shrink();
      },
    );
  }
}
