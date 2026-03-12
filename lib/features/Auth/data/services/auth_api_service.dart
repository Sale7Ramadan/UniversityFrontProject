import 'package:dio/dio.dart';
import '../models/user_model.dart';

class AuthApiService {
  final Dio dio;

  AuthApiService(this.dio);

  Future<UserModel?> getSingleUser() async {
    final res = await dio.get('/users');

    final data = res.data;
    if (data is List && data.isNotEmpty) {
      return UserModel.fromJson(data.first);
    }

    return null;
  }
}
