import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../models/flight.dart';
import '../services/flight_service.dart';

// States
abstract class FlightSearchState extends Equatable {
  const FlightSearchState();

  @override
  List<Object?> get props => [];
}

class FlightSearchInitial extends FlightSearchState {}

class FlightSearchLoading extends FlightSearchState {}

class FlightSearchLoaded extends FlightSearchState {
  final List<Flight> flights;

  const FlightSearchLoaded(this.flights);

  @override
  List<Object?> get props => [flights];
}

class FlightSearchError extends FlightSearchState {
  final String message;

  const FlightSearchError(this.message);

  @override
  List<Object?> get props => [message];
}

class CitiesLoaded extends FlightSearchState {
  final List<String> cities;

  const CitiesLoaded(this.cities);

  @override
  List<Object?> get props => [cities];
}

// Cubit
class FlightSearchCubit extends Cubit<FlightSearchState> {
  final FlightService _flightService;

  FlightSearchCubit(this._flightService) : super(FlightSearchInitial());

  Future<void> searchFlights({
    required String from,
    required String to,
    required DateTime date,
    int passengers = 1,
  }) async {
    try {
      emit(FlightSearchLoading());
      final flights = await _flightService.searchFlights(
        from: from,
        to: to,
        date: date,
        passengers: passengers,
      );

      if (flights.isEmpty) {
        emit(const FlightSearchError('Uygun uçuş bulunamadı'));
      } else {
        emit(FlightSearchLoaded(flights));
      }
    } catch (e) {
      emit(FlightSearchError(e.toString()));
    }
  }

  Future<void> loadCities() async {
    try {
      final cities = await _flightService.getCities();
      emit(CitiesLoaded(cities));
    } catch (e) {
      emit(FlightSearchError(e.toString()));
    }
  }

  void reset() {
    emit(FlightSearchInitial());
  }
}
