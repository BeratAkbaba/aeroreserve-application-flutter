import 'package:equatable/equatable.dart';

class Address extends Equatable {
  final String? addressLabel;
  final String street;
  final String city;
  final String country;

  const Address({
    this.addressLabel,
    required this.street,
    required this.city,
    required this.country,
  });

  factory Address.fromJson(Map<String, dynamic> json) {
    return Address(
      addressLabel: json['addressLabel'] as String?,
      street: json['street'] as String,
      city: json['city'] as String,
      country: json['country'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'addressLabel': addressLabel,
      'street': street,
      'city': city,
      'country': country,
    };
  }

  @override
  List<Object?> get props => [addressLabel, street, city, country];

  @override
  String toString() {
    final label = addressLabel != null && addressLabel!.isNotEmpty
        ? '$addressLabel: '
        : '';
    return '$label$street, $city, $country';
  }
}
