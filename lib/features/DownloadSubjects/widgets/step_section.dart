import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:univsystem/features/Master-data/sections/cubit/sections_cubit.dart';
import 'package:univsystem/features/Master-data/sections/cubit/sections_state.dart';
import '../cubit/download_subjects_cubit.dart';

class StepSection extends StatelessWidget {
  const StepSection({super.key});

  @override
  Widget build(BuildContext context) {
    final downloadCubit = context.watch<DownloadSubjectsCubit>();

    return BlocBuilder<SectionsCubit, SectionsState>(
      builder: (context, state) {
        if (state is SectionsInitial) {
          context.read<SectionsCubit>().loadSections();
          return const CircularProgressIndicator();
        }

        if (state is SectionsLoading) {
          return const CircularProgressIndicator();
        }

        if (state is SectionsLoaded) {
          return DropdownButtonFormField<int>(
            decoration: const InputDecoration(
              labelText: 'اختر القسم',
              filled: true,
            ),
            value: downloadCubit.selectedSection?.sectionId,
            items: state.sections
                .map(
                  (s) => DropdownMenuItem<int>(
                    value: s.sectionId,
                    child: Text(s.name),
                  ),
                )
                .toList(),
            onChanged: (value) {
              if (value != null) {
                final section = state.sections.firstWhere(
                  (s) => s.sectionId == value,
                );
                downloadCubit.selectSection(section);
              }
            },
          );
        }

        if (state is SectionsError) {
          return Text(state.message, style: const TextStyle(color: Colors.red));
        }

        return const SizedBox.shrink();
      },
    );
  }
}
