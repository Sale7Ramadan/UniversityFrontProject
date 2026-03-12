import 'package:univsystem/features/Master-data/cities/data/model/city_model.dart';

abstract class CitiesState {}

class CitiesInitial extends CitiesState {}

class CitiesLoading extends CitiesState {}

class CitiesLoaded extends CitiesState {
  final List<CityModel> cities;
  CitiesLoaded(this.cities);
}

class CitiesError extends CitiesState {
  final String message;
  CitiesError(this.message);
}
