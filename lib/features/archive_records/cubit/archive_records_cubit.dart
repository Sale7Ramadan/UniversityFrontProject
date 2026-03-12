import 'package:flutter_bloc/flutter_bloc.dart';
import '../../student_archives/data/services/student_archives_api_service.dart';
import '../../student_archives/data/models/operation_type_model.dart';
import 'archive_records_state.dart';

class ArchiveRecordsCubit extends Cubit<ArchiveRecordsState> {
  final StudentArchivesApiService api;

  ArchiveRecordsCubit(this.api) : super(ArchiveRecordsInitial());

  List<OperationTypeModel> operationTypes = [];

  Future<void> loadOperationTypes() async {
    emit(ArchiveRecordsLoading());

    try {
      operationTypes = await api.getOperationTypes();
      emit(ArchiveRecordsLoaded(operationTypes));
    } catch (_) {
      emit(ArchiveRecordsError('فشل تحميل أنواع القيود'));
    }
  }
}
