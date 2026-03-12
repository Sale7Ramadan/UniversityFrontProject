import 'package:dio/dio.dart';
import 'package:univsystem/features/Students/data/models/create_student_model.dart';
import '../models/student_model.dart';

class StudentsApiService {
  final Dio dio;

  StudentsApiService(this.dio);

  Future<List<StudentModel>> fetchStudents() async {
    final res = await dio.get('/students');

    final data = res.data;
    if (data is! List) {
      throw Exception('Unexpected response format: expected List');
    }

    return data
        .map((e) => StudentModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<StudentModel> getStudentById(int id) async {
    final res = await dio.get('/students/$id'); // 👈 جرّب هيك
    return StudentModel.fromJson(res.data);
  }

  Future<int> createStudent(CreateStudentModel model) async {
    final res = await dio.post('/students', data: model.toJson());

    return res.data; // بيرجع ID
  }
}
