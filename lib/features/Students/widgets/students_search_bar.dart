// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:univsystem/features/Master-data/sections/cubit/sections_cubit.dart';
import 'package:univsystem/features/Master-data/years/cubit/years_cubit.dart';
import 'package:univsystem/features/Students/cubit/students_cubit.dart';
import '../views/add_student_page.dart';

class StudentsSearchBar extends StatelessWidget {
  const StudentsSearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: TextField(
            decoration: InputDecoration(
              hintText: 'بحث عن طالب...',
              filled: true,
              fillColor: Colors.white,
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),

        /// 🔹 زر إضافة طالب
        FilledButton.icon(
          onPressed: () async {
            await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => MultiBlocProvider(
                  providers: [
                    BlocProvider.value(value: context.read<SectionsCubit>()),
                    BlocProvider.value(value: context.read<YearsCubit>()),
                    BlocProvider.value(value: context.read<StudentsCubit>()),
                  ],
                  child: const AddStudentPage(),
                ),
              ),
            );
          },
          icon: const Icon(Icons.add),
          label: const Text('إضافة طالب'),
        ),
      ],
    );
  }
}
