import 'package:dio/dio.dart';
import 'package:univsystem/features/archive_records/data/Model/ArchiveRecordItem.dart';

class StudentArchivesApiiService {
  final Dio dio;

  StudentArchivesApiiService(this.dio);

  Future<List<ArchiveRecordItem>> getArchivesByOperation({
    required int operationTypeId,
    required int pageNumber,
    required int pageSize,
  }) async {
    final response = await dio.get(
      '/student-archives/by-operation-pagenumber-pagesize',
      queryParameters: {
        'operationTypeId': operationTypeId,
        'pageNumber': pageNumber,
        'pageSize': pageSize,
      },
    );

    print("STATUS: ${response.statusCode}");
    print("DATA TYPE: ${response.data.runtimeType}");
    print("DATA: ${response.data}");

    final data = response.data as List;

    return data.map((e) => ArchiveRecordItem.fromJson(e)).toList();
  }
}
