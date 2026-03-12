abstract class HigherYearRequestsState {}

class HigherYearRequestsInitial extends HigherYearRequestsState {}

class HigherYearRequestsLoading extends HigherYearRequestsState {}

class HigherYearRequestsLoaded extends HigherYearRequestsState {
  final List requests;

  HigherYearRequestsLoaded(this.requests);
}

class HigherYearRequestDetailsLoaded extends HigherYearRequestsState {
  final dynamic request;

  HigherYearRequestDetailsLoaded(this.request);
}

class HigherYearRequestsError extends HigherYearRequestsState {
  final String message;

  HigherYearRequestsError(this.message);
}
