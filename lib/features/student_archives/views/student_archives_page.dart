import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:univsystem/Core/Network/dio_client.dart';
import 'package:univsystem/features/Students/data/services/students_api_service.dart';
import 'package:univsystem/features/Master-data/sections/data/service/sections_api_service.dart';
import 'package:univsystem/features/Master-data/years/data/service/years_api_service.dart';
import 'package:univsystem/features/student_archives/widgets/operation_type_dropdown.dart';

import '../cubit/student_archives_cubit.dart';
import '../cubit/student_archives_state.dart';
import '../data/services/student_archives_api_service.dart';
import 'add_student_archive_page.dart';

class StudentArchivesPage extends StatelessWidget {
  const StudentArchivesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          StudentArchivesCubit(StudentArchivesApiService(DioClient.create()))
            ..loadOperationTypes()
            ..loadArchivesFull(
              studentsApi: StudentsApiService(DioClient.create()),
              sectionsApi: SectionsApiService(DioClient.create()),
              yearsApi: YearsApiService(DioClient.create()),
            ),
      child: const _View(),
    );
  }
}

class _View extends StatelessWidget {
  const _View();

  @override
  Widget build(BuildContext context) {
    final cubit = context.watch<StudentArchivesCubit>();

    return Scaffold(
      appBar: AppBar(title: const Text("الارشفة")),
      body: BlocBuilder<StudentArchivesCubit, StudentArchivesState>(
        builder: (context, state) {
          return Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// 🔹 Stats
                Row(
                  children: [
                    _StatCard(
                      title: "عدد السجلات",
                      value: state is StudentArchivesLoaded
                          ? state.archives.length.toString()
                          : "...",
                      icon: Icons.folder_open,
                    ),
                    const SizedBox(width: 16),
                    const _StatCard(
                      title: "آخر تحديث",
                      value: "اليوم",
                      icon: Icons.update,
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                /// 🔹 Filter + Add
                Row(
                  children: [
                    Expanded(
                      child: OperationTypeDropdown(
                        includeAll: true,
                        value: cubit.selectedOperationType,
                        onChanged: (type) {
                          if (type != null) {
                            context
                                .read<StudentArchivesCubit>()
                                .selectOperationType(type);
                          }
                        },
                      ),
                    ),
                    const SizedBox(width: 16),
                    ElevatedButton.icon(
                      icon: const Icon(Icons.add),
                      label: const Text('إضافة قيد'),
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => const AddStudentArchivePage(),
                          ),
                        );
                      },
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                /// 🔹 Styled Table
                Expanded(
                  child: Container(
                    decoration: const BoxDecoration(color: Color(0xfff4f6f9)),
                    padding: const EdgeInsets.all(24),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(.05),
                            blurRadius: 20,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          _buildHeader(),
                          const Divider(height: 1),
                          Expanded(
                            child: state is StudentArchivesLoaded
                                ? ListView.builder(
                                    itemCount: state.archives.length,
                                    itemBuilder: (context, index) {
                                      final a = state.archives[index];

                                      return _ArchiveRow(
                                        index: index,
                                        student: a.studentName,
                                        section: a.sectionName,
                                        year: a.yearName,
                                        operation: a.operationName,
                                        date:
                                            '${a.archiveDate.year}-${a.archiveDate.month}-${a.archiveDate.day}',
                                      );
                                    },
                                  )
                                : state is StudentArchivesLoading
                                ? const Center(
                                    child: CircularProgressIndicator(),
                                  )
                                : const Center(child: Text("لا توجد بيانات")),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

/// 🔹 Header
Widget _buildHeader() {
  return Container(
    height: 60,
    padding: const EdgeInsets.symmetric(horizontal: 24),
    decoration: const BoxDecoration(
      color: Color(0xff1e293b),
      borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
    ),
    child: const Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _HeaderItem("التاريخ"),
        _HeaderItem("نوع القيد"),
        _HeaderItem("السنة"),
        _HeaderItem("القسم"),
        _HeaderItem("الطالب"),
      ],
    ),
  );
}

class _HeaderItem extends StatelessWidget {
  final String text;
  const _HeaderItem(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        color: Colors.white,
        fontWeight: FontWeight.w600,
        fontSize: 14,
        letterSpacing: 0.5,
      ),
    );
  }
}

/// 🔹 Archive Row
class _ArchiveRow extends StatefulWidget {
  final int index;
  final String student;
  final String section;
  final String year;
  final String operation;
  final String date;

  const _ArchiveRow({
    required this.index,
    required this.student,
    required this.section,
    required this.year,
    required this.operation,
    required this.date,
  });

  @override
  State<_ArchiveRow> createState() => _ArchiveRowState();
}

class _ArchiveRowState extends State<_ArchiveRow> {
  bool isHover = false;

  @override
  Widget build(BuildContext context) {
    final isEven = widget.index.isEven;

    return MouseRegion(
      onEnter: (_) => setState(() => isHover = true),
      onExit: (_) => setState(() => isHover = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        height: 58,
        padding: const EdgeInsets.symmetric(horizontal: 24),
        decoration: BoxDecoration(
          color: isHover
              ? const Color(0xffe2e8f0)
              : isEven
              ? Colors.white
              : const Color(0xfff8fafc),
          border: const Border(bottom: BorderSide(color: Color(0xffe5e7eb))),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(widget.date),
            Text(widget.operation),
            Text(widget.year),
            Text(widget.section),
            Text(
              widget.student,
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }
}

/// 🔹 Stat Card
class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;

  const _StatCard({
    required this.title,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(icon, size: 28, color: Colors.blueGrey),
            const SizedBox(width: 14),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: TextStyle(color: Colors.grey.shade600)),
                const SizedBox(height: 6),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
