import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:univsystem/Core/Network/dio_client.dart';
import 'package:univsystem/features/archive_records/data/services/archive_records_api-service.dart';
import 'package:univsystem/features/Students/data/services/students_api_service.dart';
import 'package:univsystem/features/Master-data/sections/data/service/sections_api_service.dart';
import 'package:univsystem/features/Master-data/years/data/service/years_api_service.dart';

import 'archive_records_details_state.dart';
import '../data/Model/ArchiveRecordItem.dart';

class ArchiveRecordsDetailsCubit extends Cubit<ArchiveRecordsDetailsState> {
  final StudentArchivesApiiService api;

  ArchiveRecordsDetailsCubit(this.api) : super(ArchiveRecordsInitial());

  int operationTypeId = 0;
  int currentPage = 1;
  int totalPages = 1;

  /// cache للـ mapping
  Map<int, dynamic> studentsMap = {};
  Map<int, String> sectionsMap = {};
  Map<int, String> yearsMap = {};

  // =========================
  // أول تحميل
  // =========================
  Future<void> loadFirstPage(int operationType) async {
    operationTypeId = operationType;
    currentPage = 1;

    await _loadLookups(); // تحميل الطلاب والقسم والسنة مرة واحدة
    await _load();
  }

  Future<void> loadPage(int page) async {
    currentPage = page;
    await _load();
  }

  // =========================
  // تحميل lookup مرة واحدة فقط
  // =========================
  Future<void> _loadLookups() async {
    try {
      final students = await StudentsApiService(
        DioClient.create(),
      ).fetchStudents();
      final sections = await SectionsApiService(
        DioClient.create(),
      ).getSections();
      final years = await YearsApiService(DioClient.create()).getYears();

      studentsMap = {for (var s in students) s.studentId: s};
      sectionsMap = {for (var s in sections) s.sectionId: s.name};
      yearsMap = {for (var y in years) y.id: y.name};
    } catch (_) {
      // لا نوقف الصفحة لو فشل lookup
    }
  }

  // =========================
  // تحميل البيانات
  // =========================
  Future<void> _load() async {
    emit(ArchiveRecordsLoading());

    try {
      final rawRecords = await api.getArchivesByOperation(
        operationTypeId: operationTypeId,
        pageNumber: currentPage,
        pageSize: 30,
      );

      /// 👇 mapping للأسماء
      final records = rawRecords.map((r) {
        final student = studentsMap[r.studentId];

        return ArchiveRecordItem(
          archiveId: r.archiveId,
          studentId: r.studentId,
          universityNumber: r.universityNumber,
          ministerialNumber: r.ministerialNumber,
          operationType: r.operationType,
          createdAt: r.createdAt,
          totalCount: r.totalCount,
          totalPages: r.totalPages,
          studentName: student?.fullName ?? 'غير معروف',
          sectionName: sectionsMap[student?.sectionId] ?? '-',
          yearName: yearsMap[student?.yearId] ?? '-',
        );
      }).toList();

      if (records.isNotEmpty) {
        totalPages = records.first.totalPages;
      }

      emit(
        ArchiveRecordsLoaded(
          records: records,
          currentPage: currentPage,
          totalPages: totalPages,
        ),
      );
    } catch (e) {
      print(e); // مهم
      emit(ArchiveRecordsError("فشل تحميل السجلات"));
    }
  }
}
