import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/services/higher_year_requests_api_service.dart';
import 'higher_year_requests_state.dart';

class HigherYearRequestsCubit extends Cubit<HigherYearRequestsState> {
  final HigherYearRequestsApiService api;

  HigherYearRequestsCubit(this.api) : super(HigherYearRequestsInitial());

  // =========================
  // Load all requests (List)
  // =========================
  Future<void> loadRequests() async {
    emit(HigherYearRequestsLoading());

    try {
      final requests = await api.getAllRequests();
      emit(HigherYearRequestsLoaded(requests));
    } catch (e) {
      emit(HigherYearRequestsError('فشل تحميل سجل الطلبات'));
    }
  }

  // =========================
  // Load single request (Details)
  // =========================
  Future<void> loadRequestDetails(int requestId) async {
    emit(HigherYearRequestsLoading());
    print('REQUEST ID: $requestId');

    try {
      final request = await api.getRequestById(requestId);

      print('REQUEST RESPONSE: $request');

      emit(HigherYearRequestDetailsLoaded(request));
    } catch (e, stack) {
      print('❌ ERROR IN DETAILS: $e');
      print('STACK: $stack');

      emit(HigherYearRequestsError('فشل تحميل تفاصيل الطلب'));
    }
  }

  Future<void> filterRequests({
    String? studentName,
    String? universityNumber,
    int? sectionId,
    int? yearId,
  }) async {
    emit(HigherYearRequestsLoading());

    try {
      final res = await api.filterRequests(
        studentName: studentName,
        universityNumber: universityNumber,
        sectionId: sectionId,
        yearId: yearId,
      );

      emit(HigherYearRequestsLoaded(res));
    } catch (e) {
      emit(HigherYearRequestsError('فشل الفلترة'));
    }
  }
}
