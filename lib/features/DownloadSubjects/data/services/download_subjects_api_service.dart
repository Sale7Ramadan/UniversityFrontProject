import 'package:dio/dio.dart';
import 'package:univsystem/features/DownloadSubjects/data/models/higher_year_request_create_model.dart';
import '../models/student_search_model.dart';
import '../models/semester_model.dart';
import '../models/subject_model.dart';

class DownloadSubjectsApiService {
  final Dio dio;
  DownloadSubjectsApiService(this.dio);

  Future<List<StudentSearchModel>> searchStudent({
    String? universityNumber,
    String? fullName,
  }) async {
    try {
      print('➡️ API CALL START');

      final response = await dio.get(
        '/students/search',
        queryParameters: {
          if (universityNumber != null) 'universityNumber': universityNumber,
          if (fullName != null) 'fullName': fullName,
        },
      );

      print('✅ API RESPONSE: ${response.data}');

      return (response.data as List)
          .map((e) => StudentSearchModel.fromJson(e))
          .toList();
    } catch (e, s) {
      print('❌ API ERROR: $e');
      print('STACK: $s');
      rethrow;
    }
  }

  Future<List<SemesterModel>> getSemesters(int yearId) async {
    final res = await dio.get('/years/$yearId/semesters');
    return (res.data as List).map((e) => SemesterModel.fromJson(e)).toList();
  }

  Future<List<SubjectModel>> getSubjects({
    required int sectionId,
    required int yearId,
    required int semesterId,
  }) async {
    final path = '/subjects/$yearId,$sectionId,$semesterId/subjects';

    print('🌐 GET $path');
    print(
      '📨 QUERY: yearId=$yearId, sectionId=$sectionId, semesterId=$semesterId',
    );

    final res = await dio.get(
      path,
      queryParameters: {
        'yearId': yearId,
        'sectionId': sectionId,
        'semesterId': semesterId,
      },
    );

    print('📦 SUBJECTS RESPONSE: ${res.data}');

    return (res.data as List).map((e) => SubjectModel.fromJson(e)).toList();
  }

  Future<void> submitHigherYearRequest(
    HigherYearRequestCreateModel model,
  ) async {
    try {
      print('📤 POST /api/HigherYearRequests');
      print('BODY: ${model.toJson()}');

      await dio.post('/HigherYearRequests', data: model.toJson());

      print('✅ REQUEST SUBMITTED');
    } catch (e, s) {
      print('❌ SUBMIT ERROR: $e');
      print('STACK: $s');
      rethrow;
    }
  }
}
