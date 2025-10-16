import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../models/ticket.dart';
import '../models/flight.dart';
import '../models/passenger.dart';
import '../services/booking_service.dart';

// States
abstract class BookingState extends Equatable {
  const BookingState();

  @override
  List<Object?> get props => [];
}

class BookingInitial extends BookingState {}

class BookingLoading extends BookingState {}

class BookingSuccess extends BookingState {
  final Ticket ticket;

  const BookingSuccess(this.ticket);

  @override
  List<Object?> get props => [ticket];
}

class BookingError extends BookingState {
  final String message;

  const BookingError(this.message);

  @override
  List<Object?> get props => [message];
}

class TicketsLoaded extends BookingState {
  final List<Ticket> tickets;

  const TicketsLoaded(this.tickets);

  @override
  List<Object?> get props => [tickets];
}

class TicketCancelled extends BookingState {
  final String ticketId;

  const TicketCancelled(this.ticketId);

  @override
  List<Object?> get props => [ticketId];
}

// Cubit
class BookingCubit extends Cubit<BookingState> {
  final BookingService _bookingService;

  BookingCubit(this._bookingService) : super(BookingInitial());

  Future<void> bookFlight({
    required Flight flight,
    required List<Passenger> passengers,
  }) async {
    try {
      emit(BookingLoading());
      final ticket = await _bookingService.bookFlight(
        flight: flight,
        passengers: passengers,
      );
      emit(BookingSuccess(ticket));
    } catch (e) {
      emit(BookingError(e.toString()));
    }
  }

  Future<void> loadUserTickets() async {
    try {
      emit(BookingLoading());
      final tickets = await _bookingService.getUserTickets();
      emit(TicketsLoaded(tickets));
    } catch (e) {
      emit(BookingError(e.toString()));
    }
  }

  Future<void> cancelTicket(String ticketId) async {
    try {
      emit(BookingLoading());
      await _bookingService.cancelTicket(ticketId);
      emit(TicketCancelled(ticketId));
      // Reload tickets after cancellation
      await loadUserTickets();
    } catch (e) {
      emit(BookingError(e.toString()));
    }
  }

  List<String> getAvailableSeats(Flight flight, int count) {
    return _bookingService.getAvailableSeats(flight, count);
  }

  void reset() {
    emit(BookingInitial());
  }
}
