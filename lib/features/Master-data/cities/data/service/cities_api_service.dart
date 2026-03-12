import 'package:dio/dio.dart';
import 'package:univsystem/features/Master-data/cities/data/model/city_model.dart';

class CitiesApiService {
  final Dio dio;

  CitiesApiService(this.dio);

  Future<List<CityModel>> getCities() async {
    final response = await dio.get('/cities');
    return (response.data as List).map((e) => CityModel.fromJson(e)).toList();
  }
}
