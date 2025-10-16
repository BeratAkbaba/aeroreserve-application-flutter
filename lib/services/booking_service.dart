import 'dart:async';
import 'dart:math';
import '../models/ticket.dart';
import '../models/flight.dart';
import '../models/passenger.dart';

class BookingService {
  final List<Ticket> _tickets = [];

  Future<Ticket> bookFlight({
    required Flight flight,
    required List<Passenger> passengers,
  }) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 2));

    // Check if enough seats available
    if (flight.availableSeats < passengers.length) {
      throw Exception('Yeterli koltuk yok');
    }

    // Generate booking reference
    final bookingRef = _generateBookingReference();

    // Calculate total price
    final totalPrice = flight.price * passengers.length;

    final ticket = Ticket(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      bookingReference: bookingRef,
      flight: flight,
      passengers: passengers,
      bookingDate: DateTime.now(),
      totalPrice: totalPrice,
      status: TicketStatus.confirmed,
    );

    _tickets.add(ticket);

    return ticket;
  }

  Future<List<Ticket>> getUserTickets() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return List.from(_tickets);
  }

  Future<Ticket> getTicketById(String id) async {
    await Future.delayed(const Duration(milliseconds: 300));

    final ticket = _tickets.firstWhere(
      (t) => t.id == id,
      orElse: () => throw Exception('Bilet bulunamadı'),
    );

    return ticket;
  }

  Future<void> cancelTicket(String ticketId) async {
    await Future.delayed(const Duration(seconds: 1));

    final index = _tickets.indexWhere((t) => t.id == ticketId);

    if (index == -1) {
      throw Exception('Bilet bulunamadı');
    }

    final ticket = _tickets[index];
    final updatedTicket = Ticket(
      id: ticket.id,
      bookingReference: ticket.bookingReference,
      flight: ticket.flight,
      passengers: ticket.passengers,
      bookingDate: ticket.bookingDate,
      totalPrice: ticket.totalPrice,
      status: TicketStatus.cancelled,
    );

    _tickets[index] = updatedTicket;
  }

  List<String> getAvailableSeats(Flight flight, int count) {
    final seats = <String>[];
    final rows = ['A', 'B', 'C', 'D', 'E', 'F'];

    for (int i = 1; i <= count && seats.length < count; i++) {
      for (var row in rows) {
        if (seats.length >= count) break;
        seats.add('$i$row');
      }
    }

    return seats.take(min(30, flight.availableSeats)).toList();
  }

  String _generateBookingReference() {
    const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    final random = Random();
    return String.fromCharCodes(
      Iterable.generate(
        6,
        (_) => chars.codeUnitAt(random.nextInt(chars.length)),
      ),
    );
  }
}
