import 'package:flutter/foundation.dart';
import 'package:fruit_dashboard/feature/order/domain/entities/shipping_address_entity.dart';

class ShippingAddressModel {
  String? name;
  String? phone;
  String? address;
  String? city;
  String? email;
  String? addresDetails;

  ShippingAddressModel({
    this.name,
    this.phone,
    this.address,
    this.addresDetails,
    this.city,
    this.email,
  });

  @override
  String toString() {
    return '$address $addresDetails $city';
  }

  factory ShippingAddressModel.fromJson(Map<String, dynamic> json) {
    return ShippingAddressModel(
      name: json['name'],
      phone: json['phone'],
      address: json['address'],
      addresDetails: json['addresDetails'],
      city: json['city'],
      email: json['email'],
    );
  }
  toJson() {
    return {
      'name': name,
      'phone': phone,
      'address': address,
      'addresDetails': addresDetails,
      'city': city,
      'email': email,
    };
  }

  toEntity() {
    return ShippingAddressEntity(
      name: name,
      phone: phone,
      address: address,
      addresDetails: addresDetails,
      city: city,
      email: email,
    );
  }
}
