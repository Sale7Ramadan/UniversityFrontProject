import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:univsystem/features/Students/data/models/create_student_model.dart';
import '../data/repositories/students_repository.dart';
import 'students_state.dart';

class StudentsCubit extends Cubit<StudentsState> {
  final StudentsRepository repo;

  StudentsCubit(this.repo) : super(StudentsInitial());

  Future<void> loadStudents() async {
    emit(StudentsLoading());
    try {
      final students = await repo.getStudents();
      emit(StudentsLoaded(students));
    } catch (e) {
      emit(StudentsError(e.toString()));
    }
  }

  Future<void> addStudent(CreateStudentModel model) async {
    try {
      emit(StudentsLoading());

      await repo.createStudent(model);

      emit(StudentAddedSuccessfully()); // 🔥 أهم سطر
    } catch (e) {
      emit(StudentsError("فشل إضافة الطالب"));
    }
  }
}
