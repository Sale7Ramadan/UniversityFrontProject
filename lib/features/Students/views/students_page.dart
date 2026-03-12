import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../Master-data/sections/cubit/sections_cubit.dart';
import '../../Master-data/sections/cubit/sections_state.dart';
import '../../Master-data/years/cubit/years_cubit.dart';
import '../../Master-data/years/cubit/years_state.dart';

import '../cubit/students_cubit.dart';
import '../cubit/students_state.dart';
import '../widgets/students_search_bar.dart';
import '../widgets/students_table.dart';

class StudentsPage extends StatelessWidget {
  const StudentsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => SectionsCubit(context.read())..loadSections(),
        ),
        BlocProvider(
          create: (context) => YearsCubit(context.read())..loadYears(),
        ),
      ],
      child: BlocListener<StudentsCubit, StudentsState>(
        listener: (context, state) {
          if (state is StudentAddedSuccessfully) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("تم حفظ الطالب بنجاح")),
            );

            // إعادة تحميل الطلاب
            context.read<StudentsCubit>().loadStudents();
          }
        },
        child: BlocBuilder<StudentsCubit, StudentsState>(
          builder: (context, studentsState) {
            return BlocBuilder<SectionsCubit, SectionsState>(
              builder: (context, sectionsState) {
                return BlocBuilder<YearsCubit, YearsState>(
                  builder: (context, yearsState) {
                    Widget content;

                    if (studentsState is StudentsLoading ||
                        sectionsState is SectionsLoading ||
                        yearsState is YearsLoading) {
                      content = const Center(
                        child: CircularProgressIndicator(),
                      );
                    } else if (studentsState is StudentsError) {
                      content = Center(
                        child: Text('Error: ${studentsState.message}'),
                      );
                    } else if (sectionsState is SectionsError) {
                      content = Center(
                        child: Text('Error: ${sectionsState.message}'),
                      );
                    } else if (yearsState is YearsError) {
                      content = Center(
                        child: Text('Error: ${yearsState.message}'),
                      );
                    } else if (studentsState is StudentsLoaded &&
                        sectionsState is SectionsLoaded &&
                        yearsState is YearsLoaded) {
                      content = StudentsTable(
                        students: studentsState.students,
                        sections: sectionsState.sections,
                        years: yearsState.years,
                      );
                    } else {
                      content = const SizedBox.shrink();
                    }

                    return Scaffold(
                      appBar: AppBar(title: const Text("الطلاب")),
                      body: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const StudentsSearchBar(),
                            const SizedBox(height: 20),
                            Expanded(child: content),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            );
          },
        ),
      ),
    );
  }
}
