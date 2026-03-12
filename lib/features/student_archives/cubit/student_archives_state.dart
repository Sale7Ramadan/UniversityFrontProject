import 'package:univsystem/features/student_archives/data/models/student_archive_view_model.dart';

import '../data/models/operation_type_model.dart';

abstract class StudentArchivesState {}

class StudentArchivesInitial extends StudentArchivesState {}

class StudentArchivesLoading extends StudentArchivesState {}

class OperationTypesLoaded extends StudentArchivesState {
  final List<OperationTypeModel> operationTypes;

  OperationTypesLoaded(this.operationTypes);
}

class StudentArchivesLoaded extends StudentArchivesState {
  final List<StudentArchiveViewModel> archives;

  StudentArchivesLoaded(this.archives);
}

class StudentArchiveSaved extends StudentArchivesState {}

class StudentArchivesError extends StudentArchivesState {
  final String message;

  StudentArchivesError(this.message);
}
