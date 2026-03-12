import 'package:univsystem/features/DownloadSubjects/data/models/subject_model.dart';

abstract class DownloadSubjectsState {}

class DownloadSubjectsInitial extends DownloadSubjectsState {}

class DownloadSubjectsLoading extends DownloadSubjectsState {}

class DownloadSubjectsError extends DownloadSubjectsState {
  final String message;
  DownloadSubjectsError(this.message);
}

// ================= Student =================
class StudentLoaded extends DownloadSubjectsState {}

class StudentConfirmed extends DownloadSubjectsState {}

// ================= Semesters =================
class SemestersLoaded extends DownloadSubjectsState {}

// ================= Subjects =================
class SubjectsLoaded extends DownloadSubjectsState {
  final List<SubjectModel> subjects;
  SubjectsLoaded(this.subjects);
}

class DownloadSubjectsSuccess extends DownloadSubjectsState {}
