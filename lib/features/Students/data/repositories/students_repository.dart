import '../models/student_model.dart';
import '../services/students_api_service.dart';
import '../models/create_student_model.dart';

class StudentsRepository {
  final StudentsApiService api;

  StudentsRepository(this.api);

  Future<List<StudentModel>> getStudents() {
    return api.fetchStudents();
  }

  /// 🔹 إضافة طالب جديد
  Future<int> createStudent(CreateStudentModel model) {
    return api.createStudent(model);
  }
}
