import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:univsystem/features/Master-data/cities/data/service/cities_api_service.dart';
import 'cities_state.dart';

class CitiesCubit extends Cubit<CitiesState> {
  final CitiesApiService api;

  CitiesCubit(this.api) : super(CitiesInitial());

  Future<void> loadCities() async {
    emit(CitiesLoading());
    try {
      final data = await api.getCities();
      emit(CitiesLoaded(data));
    } catch (e) {
      emit(CitiesError('فشل تحميل المدن'));
    }
  }
}
