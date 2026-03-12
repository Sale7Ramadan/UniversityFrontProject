import 'package:univsystem/features/archive_records/data/Model/ArchiveRecordItem.dart';

abstract class ArchiveRecordsDetailsState {}

class ArchiveRecordsInitial extends ArchiveRecordsDetailsState {}

class ArchiveRecordsLoading extends ArchiveRecordsDetailsState {}

class ArchiveRecordsLoaded extends ArchiveRecordsDetailsState {
  final List<ArchiveRecordItem> records;
  final int currentPage;
  final int totalPages;

  ArchiveRecordsLoaded({
    required this.records,
    required this.currentPage,
    required this.totalPages,
  });
}

class ArchiveRecordsError extends ArchiveRecordsDetailsState {
  final String message;
  ArchiveRecordsError(this.message);
}
