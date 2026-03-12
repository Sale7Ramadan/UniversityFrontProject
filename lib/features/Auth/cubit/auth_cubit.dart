import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/services/auth_api_service.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthApiService api;

  AuthCubit(this.api) : super(AuthInitial());

  Future<void> login({
    required String username,
    required String password,
  }) async {
    emit(AuthLoading());

    try {
      final user = await api.getSingleUser();

      if (user == null) {
        emit(AuthError('لا يوجد مستخدم بالنظام'));
        return;
      }

      if (user.username == username) {
        emit(AuthAuthenticated());
      } else {
        emit(AuthError('اسم المستخدم غير صحيح'));
      }
    } catch (e) {
      emit(AuthError('حدث خطأ أثناء تسجيل الدخول'));
    }
  }

  void logout() {
    emit(AuthInitial());
  }
}
