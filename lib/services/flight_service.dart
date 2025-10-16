import 'dart:async';
import '../models/flight.dart';

class FlightService {
  // Mock uçuş verileri
  final List<Flight> _mockFlights = [
    Flight(
      id: '1',
      flightNumber: 'TK1234',
      airline: 'Türk Hava Yolları',
      from: 'İstanbul',
      to: 'Ankara',
      departureTime: DateTime.now().add(const Duration(days: 1, hours: 10)),
      arrivalTime: DateTime.now().add(const Duration(days: 1, hours: 11, minutes: 15)),
      price: 850.00,
      availableSeats: 45,
      aircraftType: 'Boeing 737',
    ),
    Flight(
      id: '2',
      flightNumber: 'PC5678',
      airline: 'Pegasus',
      from: 'İstanbul',
      to: 'Ankara',
      departureTime: DateTime.now().add(const Duration(days: 1, hours: 14)),
      arrivalTime: DateTime.now().add(const Duration(days: 1, hours: 15, minutes: 10)),
      price: 650.00,
      availableSeats: 32,
      aircraftType: 'Airbus A320',
    ),
    Flight(
      id: '3',
      flightNumber: 'TK5555',
      airline: 'Türk Hava Yolları',
      from: 'İstanbul',
      to: 'İzmir',
      departureTime: DateTime.now().add(const Duration(days: 2, hours: 9)),
      arrivalTime: DateTime.now().add(const Duration(days: 2, hours: 10, minutes: 20)),
      price: 920.00,
      availableSeats: 28,
      aircraftType: 'Boeing 737',
    ),
    Flight(
      id: '4',
      flightNumber: 'PC9999',
      airline: 'Pegasus',
      from: 'İstanbul',
      to: 'İzmir',
      departureTime: DateTime.now().add(const Duration(days: 2, hours: 16)),
      arrivalTime: DateTime.now().add(const Duration(days: 2, hours: 17, minutes: 15)),
      price: 750.00,
      availableSeats: 50,
      aircraftType: 'Airbus A320',
    ),
    Flight(
      id: '5',
      flightNumber: 'TK7777',
      airline: 'Türk Hava Yolları',
      from: 'Ankara',
      to: 'İstanbul',
      departureTime: DateTime.now().add(const Duration(days: 3, hours: 8)),
      arrivalTime: DateTime.now().add(const Duration(days: 3, hours: 9, minutes: 10)),
      price: 880.00,
      availableSeats: 40,
      aircraftType: 'Boeing 737',
    ),
    Flight(
      id: '6',
      flightNumber: 'SJ1111',
      airline: 'SunExpress',
      from: 'İzmir',
      to: 'Ankara',
      departureTime: DateTime.now().add(const Duration(days: 1, hours: 12)),
      arrivalTime: DateTime.now().add(const Duration(days: 1, hours: 13, minutes: 25)),
      price: 720.00,
      availableSeats: 35,
      aircraftType: 'Boeing 737',
    ),
  ];

  Future<List<Flight>> searchFlights({
    required String from,
    required String to,
    required DateTime date,
    int passengers = 1,
  }) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));

    // Filter flights based on search criteria
    final results = _mockFlights.where((flight) {
      final matchesRoute = flight.from.toLowerCase() == from.toLowerCase() &&
          flight.to.toLowerCase() == to.toLowerCase();

      final matchesDate = flight.departureTime.year == date.year &&
          flight.departureTime.month == date.month &&
          flight.departureTime.day == date.day;

      final hasEnoughSeats = flight.availableSeats >= passengers;

      return matchesRoute && matchesDate && hasEnoughSeats;
    }).toList();

    return results;
  }

  Future<Flight> getFlightById(String id) async {
    await Future.delayed(const Duration(milliseconds: 500));

    final flight = _mockFlights.firstWhere(
      (f) => f.id == id,
      orElse: () => throw Exception('Uçuş bulunamadı'),
    );

    return flight;
  }

  Future<List<String>> getCities() async {
    await Future.delayed(const Duration(milliseconds: 300));

    // Unique cities from all flights
    final cities = <String>{};
    for (var flight in _mockFlights) {
      cities.add(flight.from);
      cities.add(flight.to);
    }

    return cities.toList()..sort();
  }
}
