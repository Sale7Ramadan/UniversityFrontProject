import 'package:dio/dio.dart';
import 'package:univsystem/features/Master-data/sections/data/model/section_model.dart';

class SectionsApiService {
  final Dio dio;
  SectionsApiService(this.dio);

  Future<List<SectionModel>> getSections() async {
    print('🌐 GET /api/sections');
    final res = await dio.get('/sections');
    print('📦 RESPONSE: ${res.data}');
    return (res.data as List).map((e) => SectionModel.fromJson(e)).toList();
  }
}
