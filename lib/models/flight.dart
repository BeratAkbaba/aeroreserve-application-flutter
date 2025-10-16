import 'package:equatable/equatable.dart';

class Flight extends Equatable {
  final String id;
  final String flightNumber;
  final String airline;
  final String from;
  final String to;
  final DateTime departureTime;
  final DateTime arrivalTime;
  final double price;
  final int availableSeats;
  final String aircraftType;

  const Flight({
    required this.id,
    required this.flightNumber,
    required this.airline,
    required this.from,
    required this.to,
    required this.departureTime,
    required this.arrivalTime,
    required this.price,
    required this.availableSeats,
    required this.aircraftType,
  });

  Duration get duration => arrivalTime.difference(departureTime);

  factory Flight.fromJson(Map<String, dynamic> json) {
    return Flight(
      id: json['id'] as String,
      flightNumber: json['flightNumber'] as String,
      airline: json['airline'] as String,
      from: json['from'] as String,
      to: json['to'] as String,
      departureTime: DateTime.parse(json['departureTime'] as String),
      arrivalTime: DateTime.parse(json['arrivalTime'] as String),
      price: (json['price'] as num).toDouble(),
      availableSeats: json['availableSeats'] as int,
      aircraftType: json['aircraftType'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'flightNumber': flightNumber,
      'airline': airline,
      'from': from,
      'to': to,
      'departureTime': departureTime.toIso8601String(),
      'arrivalTime': arrivalTime.toIso8601String(),
      'price': price,
      'availableSeats': availableSeats,
      'aircraftType': aircraftType,
    };
  }

  @override
  List<Object?> get props => [
        id,
        flightNumber,
        airline,
        from,
        to,
        departureTime,
        arrivalTime,
        price,
        availableSeats,
        aircraftType,
      ];
}
