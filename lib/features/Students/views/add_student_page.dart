import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../Master-data/sections/cubit/sections_cubit.dart';
import '../../Master-data/sections/cubit/sections_state.dart';
import '../../Master-data/years/cubit/years_cubit.dart';
import '../../Master-data/years/cubit/years_state.dart';

import '../cubit/students_cubit.dart';
import '../cubit/students_state.dart';
import '../data/models/create_student_model.dart';

class AddStudentPage extends StatefulWidget {
  const AddStudentPage({super.key});

  @override
  State<AddStudentPage> createState() => _AddStudentPageState();
}

class _AddStudentPageState extends State<AddStudentPage> {
  final _formKey = GlobalKey<FormState>();

  final universityController = TextEditingController();
  final firstController = TextEditingController();
  final lastController = TextEditingController();
  final ministerialController = TextEditingController();
  final fatherController = TextEditingController();
  final motherController = TextEditingController();
  final birthDateController = TextEditingController();

  DateTime? birthDate;
  int? selectedSection;
  int? selectedYear;
  int selectedCity = 1;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xffeef1f5),
        appBar: AppBar(
          title: const Text("إضافة طالب"),
          centerTitle: true,
          elevation: 0,
        ),
        body: BlocListener<StudentsCubit, StudentsState>(
          listener: (context, state) {
            if (state is StudentAddedSuccessfully) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("تم حفظ الطالب بنجاح")),
              );
              Navigator.pop(context);
            }

            if (state is StudentsError) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(state.message)));
            }
          },
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: _formKey,
              child: ListView(
                children: [
                  /// معلومات أساسية
                  _buildCard(
                    child: Column(
                      children: [
                        _buildTextField(
                          controller: universityController,
                          label: "الرقم الجامعي",
                          validator: (v) =>
                              v!.isEmpty ? "الرقم الجامعي مطلوب" : null,
                        ),
                        const SizedBox(height: 14),
                        _buildTextField(
                          controller: firstController,
                          label: "الاسم الأول",
                          validator: (v) =>
                              v!.isEmpty ? "الاسم الأول مطلوب" : null,
                        ),
                        const SizedBox(height: 14),
                        _buildTextField(
                          controller: lastController,
                          label: "الاسم الأخير",
                          validator: (v) =>
                              v!.isEmpty ? "الاسم الأخير مطلوب" : null,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 18),

                  /// معلومات إضافية
                  _buildCard(
                    child: Column(
                      children: [
                        _buildTextField(
                          controller: ministerialController,
                          label: "الرقم الوزاري",
                        ),
                        const SizedBox(height: 14),
                        _buildTextField(
                          controller: fatherController,
                          label: "اسم الأب",
                        ),
                        const SizedBox(height: 14),
                        _buildTextField(
                          controller: motherController,
                          label: "اسم الأم",
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 18),

                  /// تاريخ + قسم + سنة
                  _buildCard(
                    child: Column(
                      children: [
                        /// تاريخ الميلاد
                        TextFormField(
                          controller: birthDateController,
                          keyboardType: TextInputType.datetime,
                          decoration: InputDecoration(
                            labelText: "تاريخ الميلاد",
                            hintText: "مثال: 2001-10-20 أو 20/10/2001",
                            helperText:
                                "اكتب بأي صيغة (يوم-شهر-سنة أو سنة-شهر-يوم)",
                            suffixIcon: IconButton(
                              icon: const Icon(Icons.calendar_today),
                              onPressed: () async {
                                final picked = await showDatePicker(
                                  context: context,
                                  initialDate: DateTime(2000),
                                  firstDate: DateTime(1980),
                                  lastDate: DateTime.now(),
                                );

                                if (picked != null) {
                                  birthDate = picked;
                                  birthDateController.text =
                                      "${picked.year}-${picked.month}-${picked.day}";
                                }
                              },
                            ),
                            filled: true,
                            fillColor: const Color(0xfff4f6f9),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide.none,
                            ),
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "تاريخ الميلاد مطلوب";
                            }

                            final parsed = _parseFlexibleDate(value);
                            if (parsed == null) {
                              return "صيغة غير مفهومة للتاريخ";
                            }

                            birthDate = parsed;
                            return null;
                          },
                        ),
                        const SizedBox(height: 14),

                        /// القسم
                        BlocBuilder<SectionsCubit, SectionsState>(
                          builder: (context, state) {
                            if (state is SectionsLoaded) {
                              return DropdownButtonFormField<int>(
                                decoration: _dropdownDecoration("اختر القسم"),
                                value: selectedSection,
                                items: state.sections
                                    .map(
                                      (s) => DropdownMenuItem(
                                        value: s.sectionId,
                                        child: Text(s.name),
                                      ),
                                    )
                                    .toList(),
                                onChanged: (v) =>
                                    setState(() => selectedSection = v),
                                validator: (v) =>
                                    v == null ? "اختر القسم" : null,
                              );
                            }
                            return const CircularProgressIndicator();
                          },
                        ),

                        const SizedBox(height: 14),

                        /// السنة
                        BlocBuilder<YearsCubit, YearsState>(
                          builder: (context, state) {
                            if (state is YearsLoaded) {
                              return DropdownButtonFormField<int>(
                                decoration: _dropdownDecoration("اختر السنة"),
                                value: selectedYear,
                                items: state.years
                                    .map(
                                      (y) => DropdownMenuItem(
                                        value: y.id,
                                        child: Text(y.name),
                                      ),
                                    )
                                    .toList(),
                                onChanged: (v) =>
                                    setState(() => selectedYear = v),
                                validator: (v) =>
                                    v == null ? "اختر السنة" : null,
                              );
                            }
                            return const CircularProgressIndicator();
                          },
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 28),

                  /// زر الحفظ
                  BlocBuilder<StudentsCubit, StudentsState>(
                    builder: (context, state) {
                      return ElevatedButton(
                        onPressed: state is StudentsLoading
                            ? null
                            : _saveStudent,
                        style: ElevatedButton.styleFrom(
                          elevation: 0,
                          backgroundColor: const Color(0xff2e6df6),
                          padding: const EdgeInsets.symmetric(vertical: 18),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: state is StudentsLoading
                            ? const SizedBox(
                                height: 22,
                                width: 22,
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 2,
                                ),
                              )
                            : const Text(
                                "حفظ الطالب",
                                style: TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// حفظ الطالب
  void _saveStudent() {
    if (!_formKey.currentState!.validate()) return;

    final parsedDate = _parseFlexibleDate(birthDateController.text);

    if (parsedDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("صيغة تاريخ الميلاد غير صحيحة")),
      );
      return;
    }

    final model = CreateStudentModel(
      universityNumber: universityController.text,
      firstName: firstController.text,
      lastName: lastController.text,
      ministerialNumber: ministerialController.text,
      fatherName: fatherController.text,
      motherName: motherController.text,
      birthDate: parsedDate, // 🔥 هون الحل
      cityId: selectedCity,
      sectionId: selectedSection!,
      yearId: selectedYear!,
    );

    context.read<StudentsCubit>().addStudent(model);
  }

  /// تصميم Card
  Widget _buildCard({required Widget child}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(padding: const EdgeInsets.all(18), child: child),
    );
  }

  /// TextField موحد
  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        filled: true,
        fillColor: const Color(0xfff4f6f9),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
      validator: validator,
    );
  }

  /// Dropdown decoration
  InputDecoration _dropdownDecoration(String hint) {
    return InputDecoration(
      filled: true,
      fillColor: const Color(0xfff4f6f9),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      hintText: hint,
    );
  }
}

DateTime? _parseFlexibleDate(String input) {
  input = input.trim();

  // توحيد الفواصل
  input = input.replaceAll('/', '-');

  final parts = input.split('-');

  if (parts.length != 3) return null;

  int? day;
  int? month;
  int? year;

  // إذا السنة بالبداية
  if (parts[0].length == 4) {
    year = int.tryParse(parts[0]);
    month = int.tryParse(parts[1]);
    day = int.tryParse(parts[2]);
  }
  // إذا السنة بالنهاية
  else if (parts[2].length == 4) {
    day = int.tryParse(parts[0]);
    month = int.tryParse(parts[1]);
    year = int.tryParse(parts[2]);
  } else {
    return null;
  }

  if (day == null || month == null || year == null) return null;

  try {
    return DateTime(year, month, day);
  } catch (_) {
    return null;
  }
}
