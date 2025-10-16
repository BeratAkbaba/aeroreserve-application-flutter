import 'package:equatable/equatable.dart';

class Passenger extends Equatable {
  final String firstName;
  final String lastName;
  final String? passportNumber;
  final DateTime? dateOfBirth;
  final String? nationality;
  final String seatNumber;

  const Passenger({
    required this.firstName,
    required this.lastName,
    this.passportNumber,
    this.dateOfBirth,
    this.nationality,
    required this.seatNumber,
  });

  factory Passenger.fromJson(Map<String, dynamic> json) {
    return Passenger(
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
      passportNumber: json['passportNumber'] as String?,
      dateOfBirth: json['dateOfBirth'] != null
          ? DateTime.parse(json['dateOfBirth'] as String)
          : null,
      nationality: json['nationality'] as String?,
      seatNumber: json['seatNumber'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'firstName': firstName,
      'lastName': lastName,
      'passportNumber': passportNumber,
      'dateOfBirth': dateOfBirth?.toIso8601String(),
      'nationality': nationality,
      'seatNumber': seatNumber,
    };
  }

  @override
  List<Object?> get props => [
        firstName,
        lastName,
        passportNumber,
        dateOfBirth,
        nationality,
        seatNumber,
      ];
}
