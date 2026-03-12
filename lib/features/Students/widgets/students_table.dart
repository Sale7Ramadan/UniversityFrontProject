import 'package:flutter/material.dart';
import '../../Master-data/sections/data/model/section_model.dart';
import '../../Master-data/years/data/model/year_model.dart';
import '../data/models/student_model.dart';
import 'student_status_chip.dart';

class StudentsTable extends StatelessWidget {
  final List<StudentModel> students;
  final List<SectionModel> sections;
  final List<YearModel> years;

  const StudentsTable({
    super.key,
    required this.students,
    required this.sections,
    required this.years,
  });

  @override
  Widget build(BuildContext context) {
    final sectionMap = {for (var s in sections) s.sectionId: s.name};
    final yearMap = {for (var y in years) y.id: y.name};

    return Directionality(
      textDirection: TextDirection.rtl,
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
                child: ListView.builder(
                  itemCount: students.length,
                  itemBuilder: (context, index) {
                    final s = students[index];
                    final sectionName = sectionMap[s.sectionId] ?? '-';
                    final yearName = yearMap[s.yearId] ?? '-';

                    return _StudentRow(
                      index: index,
                      number: s.universityNumber,
                      name: s.fullName,
                      section: sectionName,
                      year: yearName,
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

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
          _HeaderItem("الحالة"),
          _HeaderItem("السنة"),
          _HeaderItem("القسم"),
          _HeaderItem("الاسم"),
          _HeaderItem("الرقم"),
        ],
      ),
    );
  }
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

class _StudentRow extends StatefulWidget {
  final int index;
  final String number;
  final String name;
  final String section;
  final String year;

  const _StudentRow({
    required this.index,
    required this.number,
    required this.name,
    required this.section,
    required this.year,
  });

  @override
  State<_StudentRow> createState() => _StudentRowState();
}

class _StudentRowState extends State<_StudentRow> {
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
            const StudentStatusChip(),
            Text(widget.year),
            Text(widget.section),
            Text(
              widget.name,
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
            Text(widget.number, style: const TextStyle(color: Colors.black87)),
          ],
        ),
      ),
    );
  }
}
