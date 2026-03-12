import 'package:dio/dio.dart';
import 'package:univsystem/features/higher_year_requests/data/models/higher_year_request_details.dart';
import '../models/higher_year_request_list_item.dart';

class HigherYearRequestsApiService {
  final Dio dio;
  HigherYearRequestsApiService(this.dio);

  Future<List<HigherYearRequestListItem>> getAllRequests() async {
    final res = await dio.get('/HigherYearRequests');

    return (res.data as List)
        .map((e) => HigherYearRequestListItem.fromJson(e))
        .toList();
  }

  Future<HigherYearRequestDetails> getRequestById(int id) async {
    final res = await dio.get('/HigherYearRequests/$id');
    return HigherYearRequestDetails.fromJson(res.data);
  }

  Future<List<HigherYearRequestListItem>> filterRequests({
    String? studentName,
    String? universityNumber,
    int? sectionId,
    int? yearId,
  }) async {
    final res = await dio.get(
      '/HigherYearRequests/Filter',
      queryParameters: {
        if (studentName != null) 'StudentName': studentName,
        if (universityNumber != null) 'UniversityNumber': universityNumber,
        if (sectionId != null) 'SectionId': sectionId,
        if (yearId != null) 'YearId': yearId,
      },
    );

    return (res.data as List)
        .map((e) => HigherYearRequestListItem.fromJson(e))
        .toList();
  }
}
