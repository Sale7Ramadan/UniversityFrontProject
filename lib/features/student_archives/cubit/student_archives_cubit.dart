import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:univsystem/Core/Network/dio_client.dart';
import 'package:univsystem/features/Master-data/sections/data/service/sections_api_service.dart';
import 'package:univsystem/features/Master-data/years/data/service/years_api_service.dart';
import 'package:univsystem/features/Students/data/services/students_api_service.dart';
import 'package:univsystem/features/student_archives/data/models/student_archive_view_model.dart';
import '../data/services/student_archives_api_service.dart';
import '../data/models/operation_type_model.dart';
import '../data/models/student_archive_create_model.dart';
import 'student_archives_state.dart';

class StudentArchivesCubit extends Cubit<StudentArchivesState> {
  final StudentArchivesApiService api;

  StudentArchivesCubit(this.api) : super(StudentArchivesInitial());

  List<OperationTypeModel> operationTypes = [];
  late Map<int, dynamic> studentsMap;
  late Map<int, String> sectionsMap;
  late Map<int, String> yearsMap;

  OperationTypeModel? selectedOperationType;

  /// 👈 العرض النهائي للـ UI
  List<StudentArchiveViewModel> archives = [];

  // ================================
  // تحميل أنواع القيود
  // ================================
  Future<void> loadOperationTypes() async {
    try {
      operationTypes = await api.getOperationTypes();
      emit(OperationTypesLoaded(operationTypes));
    } catch (_) {
      emit(StudentArchivesError('فشل تحميل أنواع القيود'));
    }
  }

  void setOperationType(OperationTypeModel type) {
    selectedOperationType = type;
    emit(OperationTypesLoaded(operationTypes));
  }

  Future<void> selectOperationType(OperationTypeModel value) async {
    selectedOperationType = value;

    try {
      /// 👇 إذا الكل
      if (value.operationTypeId == -1) {
        await loadArchivesFull(
          studentsApi: StudentsApiService(DioClient.create()),
          sectionsApi: SectionsApiService(DioClient.create()),
          yearsApi: YearsApiService(DioClient.create()),
        );
        return;
      }

      /// 👇 فلترة فقط بدون Loading عام
      final filteredRaw = await api.getArchivesByOperationType(
        value.operationTypeId,
      );

      archives = filteredRaw.map((a) {
        final student = studentsMap[a.studentId];

        return StudentArchiveViewModel(
          studentName: (studentsMap[a.studentId]?.fullName) ?? 'غير معروف',
          sectionName: sectionsMap[student?.sectionId] ?? '-',
          yearName: yearsMap[student?.yearId] ?? '-',
          operationName: a.operationType,
          archiveDate: a.createdAt,
        );
      }).toList();

      emit(StudentArchivesLoaded(archives));
    } catch (e) {
      emit(StudentArchivesError('فشل فلترة القيود'));
    }
  }

  // ================================
  // تحميل كل الأرشيف (بالأسماء)
  // ================================
  Future<void> loadArchivesFull({
    required StudentsApiService studentsApi,
    required SectionsApiService sectionsApi,
    required YearsApiService yearsApi,
  }) async {
    emit(StudentArchivesLoading());

    try {
      final archivesRaw = await api
          .fetchStudentArchives(); // List<StudentArchiveModel>
      final students = await studentsApi.fetchStudents();
      final sections = await sectionsApi.getSections();
      final years = await yearsApi.getYears();

      studentsMap = {for (var s in students) s.studentId: s};
      sectionsMap = {for (var s in sections) s.sectionId: s.name};
      yearsMap = {for (var y in years) y.id: y.name};
      final operationsMap = {
        for (var o in operationTypes) o.operationTypeId: o.name,
      };

      archives = archivesRaw.map((a) {
        final student = studentsMap[a.studentId];

        return StudentArchiveViewModel(
          studentName: student?.fullName ?? 'غير معروف',
          sectionName: sectionsMap[student?.sectionId] ?? '-',
          yearName: yearsMap[student?.yearId] ?? '-',
          operationName: operationsMap[a.operationType] ?? '-',
          archiveDate: a.archiveDate,
        );
      }).toList();

      emit(StudentArchivesLoaded(archives));
    } catch (_) {
      emit(StudentArchivesError('فشل تحميل سجل الأرشفة'));
    }
  }

  // ================================
  // حفظ قيد
  // ================================
  Future<void> saveArchive({required int studentId}) async {
    if (selectedOperationType == null) {
      emit(StudentArchivesError('يرجى اختيار نوع القيد'));
      return;
    }

    emit(StudentArchivesLoading());

    try {
      final model = StudentArchiveCreateModel(
        archiveNumber: 1,
        studentId: studentId,
        operationType: selectedOperationType!.operationTypeId,
        archiveDate: DateTime.now(),
        userId: 1,
      );

      await api.createStudentArchive(model);
      emit(StudentArchiveSaved());
    } catch (_) {
      emit(StudentArchivesError('فشل حفظ القيد'));
    }
  }
}
