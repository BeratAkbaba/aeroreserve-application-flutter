import 'package:equatable/equatable.dart';
import 'address.dart';

class User extends Equatable {
  final String id;
  final String email;
  final String name;
  final String phone;
  final DateTime? birthDate;
  final Address? address;

  const User({
    required this.id,
    required this.email,
    required this.name,
    required this.phone,
    this.birthDate,
    this.address,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] as String,
      email: json['email'] as String,
      name: json['name'] as String,
      phone: json['phone'] as String,
      birthDate: json['birthDate'] != null
          ? DateTime.parse(json['birthDate'] as String)
          : null,
      address: json['address'] != null
          ? Address.fromJson(json['address'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'name': name,
      'phone': phone,
      'birthDate': birthDate?.toIso8601String(),
      'address': address?.toJson(),
    };
  }

  @override
  List<Object?> get props => [id, email, name, phone, birthDate, address];
}
