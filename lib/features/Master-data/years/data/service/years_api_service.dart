import 'package:dio/dio.dart';
import 'package:univsystem/features/Master-data/years/data/model/year_model.dart';

class YearsApiService {
  final Dio dio;
  YearsApiService(this.dio);

  Future<List<YearModel>> getYears() async {
    final res = await dio.get('/years');
    return (res.data as List).map((e) => YearModel.fromJson(e)).toList();
  }
}
