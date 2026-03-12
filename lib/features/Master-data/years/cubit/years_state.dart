import 'package:univsystem/features/Master-data/years/data/model/year_model.dart';

abstract class YearsState {}

class YearsInitial extends YearsState {}

class YearsLoading extends YearsState {}

class YearsLoaded extends YearsState {
  final List<YearModel> years;
  YearsLoaded(this.years);
}

class YearsError extends YearsState {
  final String message;
  YearsError(this.message);
}
