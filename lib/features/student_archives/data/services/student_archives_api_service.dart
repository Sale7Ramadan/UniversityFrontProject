import 'package:dio/dio.dart';
import 'package:univsystem/features/student_archives/data/models/student_archive_by_operation_model.dart';
import 'package:univsystem/features/student_archives/data/models/student_archive_model.dart';
import '../models/operation_type_model.dart';
import '../models/student_archive_create_model.dart';

class StudentArchivesApiService {
  final Dio dio;
  StudentArchivesApiService(this.dio);

  /// 🔹 جلب أنواع القيود
  Future<List<OperationTypeModel>> getOperationTypes() async {
    final res = await dio.get('/operation-types');

    return (res.data as List)
        .map((e) => OperationTypeModel.fromJson(e))
        .toList();
  }

  /// 🔹 إنشاء قيد جديد
  Future<void> createStudentArchive(StudentArchiveCreateModel model) async {
    await dio.post('/student-archives', data: model.toJson());
  }

  /// 🔹 جلب القيود حسب نوع القيد
  Future<List<StudentArchiveByOperationModel>> getArchivesByOperationType(
    int operationTypeId,
  ) async {
    final res = await dio.get(
      '/student-archives/by-operation',
      queryParameters: {'operationTypeId': operationTypeId},
    );

    return (res.data as List)
        .map((e) => StudentArchiveByOperationModel.fromJson(e))
        .toList();
  }

  /// 🔹 جلب كل القيود (بدون فلترة)
  Future<List<StudentArchiveModel>> fetchStudentArchives() async {
    final res = await dio.get('/student-archives/all');

    return (res.data as List)
        .map((e) => StudentArchiveModel.fromJson(e))
        .toList();
  }
}
