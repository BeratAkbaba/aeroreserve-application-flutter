import 'package:equatable/equatable.dart';
import 'flight.dart';
import 'passenger.dart';

enum TicketStatus { confirmed, cancelled, completed }

class Ticket extends Equatable {
  final String id;
  final String bookingReference;
  final Flight flight;
  final List<Passenger> passengers;
  final DateTime bookingDate;
  final double totalPrice;
  final TicketStatus status;

  const Ticket({
    required this.id,
    required this.bookingReference,
    required this.flight,
    required this.passengers,
    required this.bookingDate,
    required this.totalPrice,
    required this.status,
  });

  factory Ticket.fromJson(Map<String, dynamic> json) {
    return Ticket(
      id: json['id'] as String,
      bookingReference: json['bookingReference'] as String,
      flight: Flight.fromJson(json['flight'] as Map<String, dynamic>),
      passengers: (json['passengers'] as List)
          .map((p) => Passenger.fromJson(p as Map<String, dynamic>))
          .toList(),
      bookingDate: DateTime.parse(json['bookingDate'] as String),
      totalPrice: (json['totalPrice'] as num).toDouble(),
      status: TicketStatus.values.firstWhere(
        (e) => e.name == json['status'],
        orElse: () => TicketStatus.confirmed,
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'bookingReference': bookingReference,
      'flight': flight.toJson(),
      'passengers': passengers.map((p) => p.toJson()).toList(),
      'bookingDate': bookingDate.toIso8601String(),
      'totalPrice': totalPrice,
      'status': status.name,
    };
  }

  @override
  List<Object?> get props => [
        id,
        bookingReference,
        flight,
        passengers,
        bookingDate,
        totalPrice,
        status,
      ];
}
