class ShippingAddressEntity {
  String? name;
  String? phone;
  String? address;
  String? city;
  String? email;
  String? addresDetails;

  ShippingAddressEntity({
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
}
