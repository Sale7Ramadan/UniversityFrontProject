import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:univsystem/features/Master-data/years/data/service/years_api_service.dart';
import 'years_state.dart';

class YearsCubit extends Cubit<YearsState> {
  final YearsApiService api;

  YearsCubit(this.api) : super(YearsInitial());

  Future<void> loadYears() async {
    emit(YearsLoading());
    try {
      final data = await api.getYears();
      emit(YearsLoaded(data));
    } catch (e) {
      emit(YearsError('فشل تحميل السنوات'));
    }
  }
}
