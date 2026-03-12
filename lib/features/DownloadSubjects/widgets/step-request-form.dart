// ignore_for_file: unnecessary_null_comparison

import 'package:flutter/material.dart';
import 'dart:ui' as ui;
import 'package:intl/intl.dart';
import '../data/models/request_form_view_model.dart';

class StepRequestForm extends StatelessWidget {
  final RequestFormViewModel data;
  final bool readOnly;

  const StepRequestForm({super.key, required this.data, this.readOnly = false});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: ui.TextDirection.rtl,
      child: Center(
        child: Container(
          width: 820,
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 24),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.black),
            color: Colors.white,
          ),
          child: DefaultTextStyle(
            style: const TextStyle(
              fontSize: 13.5,
              height: 1.8,
              color: Colors.black,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _headerExact(),
                const SizedBox(height: 18),
                _titleExact(),
                const SizedBox(height: 18),
                _introText(),
                const SizedBox(height: 16),
                _studentInfoExact(),
                const SizedBox(height: 16),
                _requestText(),
                const SizedBox(height: 12),
                _selectedSubjectsLines(),
                const SizedBox(height: 12),
                _remainingSubjectsLines(),
                const SizedBox(height: 18),
                _approvalText(),
                const SizedBox(height: 24),
                _signaturesExact(),
                const SizedBox(height: 100),
                _dividerLong(),
                const SizedBox(height: 12),
                _receiptExact(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ================= HEADER =================
  Widget _headerExact() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: const [
              Text('الجمهورية العربية السورية'),
              Text('وزارة التعليم العالي'),
              Text('جامعة حلب'),
              Text('كلية الهندسة الكهربائية والإلكترونية'),
            ],
          ),
        ),
        Expanded(
          child: Center(
            child: Image.asset('lib/asset/Image/logo.png', height: 70),
          ),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text('الرقم :    /    /'),
              Text('التاريخ :    /    / 202'),
            ],
          ),
        ),
      ],
    );
  }

  // ================= TITLE =================
  Widget _titleExact() {
    return Column(
      children: const [
        Text(
          'طلب اختيار مقررات من السنة الأعلى',
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 6),
        Text(
          'الأستاذ الدكتور عميد كلية الهندسة الكهربائية والإلكترونية',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  // ================= INTRO =================
  Widget _introText() {
    final birthDateText = data.birthDate != null
        ? DateFormat('dd / MM / yyyy').format(data.birthDate!)
        : '...........................';

    return Text(
      'تحية طيبة : من مقدمه الطالبـ : ${data.fullName} '
      'بنـ :${data.fatherName}'
      ' والدتهـ : ${data.motherName}'
      ' مواليد : $birthDateText',
    );
  }

  // ================= STUDENT INFO =================
  Widget _studentInfoExact() {
    return Text(
      'الرقم الجامعي : ${data.universityNumber}    '
      'السنة : ${data.yearName}    '
      'القسم : ${data.sectionName}',
    );
  }

  Widget _requestText() {
    return const Text(
      'يرجى التفضل بالموافقة والإيعاز لمن يلزم أصولاً بما يلي: '
      'تنزيل المقررات الآتية من السنة الأعلى من الفصل الثاني للعام الدراسي 202 / 202 '
      'علماً أنني تقدمت إلى امتحانات الدورة الفصلية الأولى من هذا العام.',
    );
  }

  // ================= SUBJECTS =================
  Widget _selectedSubjectsLines() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('اسم المقرر المختار   توقيع الطالب'),
        const SizedBox(height: 6),
        ...List.generate(2, (i) {
          final name = i < data.selectedSubjects.length
              ? data.selectedSubjects[i]
              : null;

          return Text(
            '${i + 1} - ${name ?? '..............................................'}',
          );
        }),
      ],
    );
  }

  Widget _remainingSubjectsLines() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        Text('أسماء المقررات المتبقية لدى الطالبـ'),
        SizedBox(height: 6),
        Text('1 - .............................'),
        Text('2 - .............................'),
        Text('3 - .............................'),
      ],
    );
  }

  Widget _approvalText() {
    return const Text(
      'بعد الإطلاع على سجل الحياة الجامعية للطالب المذكور وأنه بريء الذمة '
      'ويحق له التقدم للفصل الدراسي الثاني وللمواد المذكورة أعلاه.',
    );
  }

  Widget _signaturesExact() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: const [
        Text('النافذة الواحدة'),
        Text('مسؤول السنة / الامتحانات'),
        Text('رئيس شعبة الامتحانات'),
        Text('عميد الكلية'),
      ],
    );
  }

  Widget _dividerLong() {
    return const Text(
      '....................................................................................................................',
    );
  }

  Widget _receiptExact() {
    String subjectName(int index) {
      if (data.selectedSubjects.length > index) {
        return data.selectedSubjects[index];
      }
      return '..............................................';
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '  : تقدم الطالبـ : ${data.fullName} '
          'بنـ :${data.fatherName}'
          'السنة : ${data.yearName}    '
          'القسم : ${data.sectionName}',
        ),
        const SizedBox(height: 6),
        const Text(
          'بطلب اختيار مقررات من السنة :                       كما هو مبين أدناه برقم ( ) '
          'وتاريخ :    /    / 202',
        ),
        const SizedBox(height: 8),
        const Text('اسم المقرر المختار'),
        Text('1 - ${subjectName(0)}'),
        Text('2 - ${subjectName(1)}'),
        const SizedBox(height: 8),
        const Text(
          'ملاحظة هامة : يحتفظ الطالب بهذه القسيمة حتى التخرج',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        const Text(
          'النافذة الواحدة                                                                                                               عميد كلية الهندسة الكهربائية والإلكترونية',
        ),
        const SizedBox(height: 100),
      ],
    );
  }
}
