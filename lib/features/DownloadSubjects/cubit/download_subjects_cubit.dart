import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:univsystem/features/DownloadSubjects/data/models/higher_year_request_create_model.dart';

// ===== إضافات جديدة 👇 =====
import '../../Students/data/services/students_api_service.dart';
import '../../Students/data/models/student_model.dart';
// ===========================

import '../../Master-data/sections/data/model/section_model.dart';
import '../../Master-data/years/data/model/year_model.dart';
import '../data/models/semester_model.dart';
import '../data/models/subject_model.dart';
import '../data/services/download_subjects_api_service.dart';
import 'download_subjects_state.dart';

class DownloadSubjectsCubit extends Cubit<DownloadSubjectsState> {
  final DownloadSubjectsApiService api;

  // ===== إضافة جديدة 👇 =====
  final StudentsApiService studentsApi;
  // ==========================

  DownloadSubjectsCubit(
    this.api,
    this.studentsApi, // 👈 إضافة
  ) : super(DownloadSubjectsInitial());

  // ================= Student =================

  // ===== تعديل النوع فقط 👇 =====
  StudentModel? student;
  // =============================

  bool studentConfirmed = false;

  bool get canGoNextFromStudentStep => student != null && studentConfirmed;

  Future<void> searchStudent(String query) async {
    emit(DownloadSubjectsLoading());

    try {
      final isNumber = int.tryParse(query) != null;

      print('SEARCH QUERY: $query');

      // 🔹 البحث (خفيف)
      final result = await api.searchStudent(
        universityNumber: isNumber ? query : null,
        fullName: isNumber ? null : query,
      );

      if (result.isEmpty) {
        emit(DownloadSubjectsError('الطالب غير موجود'));
        return;
      }

      final studentId = result.first.studentId;

      // ===== الإضافة الأساسية 👇 =====
      // 🔥 جلب بيانات الطالب الكاملة (مع birthDate)
      student = await studentsApi.getStudentById(studentId);
      // ===============================

      studentConfirmed = false;
      emit(StudentLoaded());
    } catch (e) {
      print('❌ SEARCH STUDENT ERROR: $e');
      print('STACK TRACE: $e');
      emit(DownloadSubjectsError('خطأ أثناء البحث عن الطالب'));

      emit(DownloadSubjectsError('خطأ أثناء البحث عن الطالب'));
    }
  }

  void resetSection() {
    selectedSection = null;
    emit(DownloadSubjectsInitial());
  }

  void confirmStudent() {
    if (student == null) return;
    studentConfirmed = true;
    emit(StudentConfirmed());
  }

  void resetStudent() {
    student = null;
    studentConfirmed = false;
    emit(DownloadSubjectsInitial());
  }

  // ================= Section =================
  SectionModel? selectedSection;

  void selectSection(SectionModel value) {
    selectedSection = value;
    emit(DownloadSubjectsInitial());
  }

  // ================= Year =================
  YearModel? selectedYear;

  void selectYear(YearModel value) {
    selectedYear = value;
    selectedSemester = null;
    semesters.clear();
    subjects.clear();
    selectedSubjects.clear();
    emit(DownloadSubjectsInitial());
  }

  // ================= Semesters =================
  SemesterModel? selectedSemester;
  List<SemesterModel> semesters = [];

  Future<void> loadSemesters() async {
    if (selectedYear == null) {
      print('❌ loadSemesters: selectedYear is NULL');
      return;
    }

    emit(DownloadSubjectsLoading());

    try {
      final res = await api.getSemesters(selectedYear!.id);
      semesters = res;
      emit(SemestersLoaded());
    } catch (e) {
      emit(DownloadSubjectsError('فشل تحميل الفصول'));
    }
  }

  void selectSemester(SemesterModel value) {
    selectedSemester = value;
    subjects.clear();
    selectedSubjects.clear();
    loadSubjects();
  }

  // ================= Subjects =================
  List<SubjectModel> subjects = [];
  List<SubjectModel> selectedSubjects = [];

  Future<void> loadSubjects() async {
    if (selectedSection == null ||
        selectedYear == null ||
        selectedSemester == null) {
      return;
    }

    emit(DownloadSubjectsLoading());

    try {
      subjects = await api.getSubjects(
        sectionId: selectedSection!.sectionId,
        yearId: selectedYear!.id,
        semesterId: selectedSemester!.id,
      );

      emit(SubjectsLoaded(subjects));
    } catch (e) {
      emit(DownloadSubjectsError('فشل تحميل المواد'));
    }
  }

  void toggleSubject(SubjectModel subject) {
    if (selectedSubjects.contains(subject)) {
      selectedSubjects.remove(subject);
    } else {
      if (selectedSubjects.length == 2) return;
      selectedSubjects.add(subject);
    }
    emit(SubjectsLoaded(subjects));
  }

  Future<void> submitRequest() async {
    if (student == null ||
        selectedYear == null ||
        selectedSection == null ||
        selectedSemester == null ||
        selectedSubjects.length != 2) {
      emit(DownloadSubjectsError('البيانات غير مكتملة'));
      return;
    }

    emit(DownloadSubjectsLoading());

    try {
      final request = HigherYearRequestCreateModel(
        studentId: student!.studentId,
        yearId: selectedYear!.id,
        sectionId: selectedSection!.sectionId,
        semesterId: selectedSemester!.id,
        selectedSubjectIds: selectedSubjects.map((e) => e.subjectId).toList(),
      );

      await api.submitHigherYearRequest(request);

      emit(DownloadSubjectsSuccess());
    } catch (e) {
      emit(DownloadSubjectsError('فشل إرسال الطلب'));
    }
  }

  void resetAll() {
    student = null;
    studentConfirmed = false;

    selectedSection = null;
    selectedYear = null;
    selectedSemester = null;

    semesters.clear();
    subjects.clear();
    selectedSubjects.clear();

    emit(DownloadSubjectsInitial());
  }
}
