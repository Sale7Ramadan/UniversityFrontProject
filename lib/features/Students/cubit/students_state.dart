import '../data/models/student_model.dart';

sealed class StudentsState {}

class StudentsInitial extends StudentsState {}

class StudentsLoading extends StudentsState {}

class StudentsLoaded extends StudentsState {
  final List<StudentModel> students;
  StudentsLoaded(this.students);
}

class StudentsError extends StudentsState {
  final String message;
  StudentsError(this.message);
}

class StudentAddedSuccessfully extends StudentsState {}
