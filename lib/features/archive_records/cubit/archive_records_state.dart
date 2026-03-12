import '../../student_archives/data/models/operation_type_model.dart';

abstract class ArchiveRecordsState {}

class ArchiveRecordsInitial extends ArchiveRecordsState {}

class ArchiveRecordsLoading extends ArchiveRecordsState {}

class ArchiveRecordsLoaded extends ArchiveRecordsState {
  final List<OperationTypeModel> operationTypes;
  ArchiveRecordsLoaded(this.operationTypes);
}

class ArchiveRecordsError extends ArchiveRecordsState {
  final String message;
  ArchiveRecordsError(this.message);
}
