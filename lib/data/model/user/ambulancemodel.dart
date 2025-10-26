class AmbulanceModel {
  final int id;
  final String vehicleNumber;
  final String phoneNumber;
  final String address;

  AmbulanceModel({
    required this.id,
    required this.vehicleNumber,
    required this.phoneNumber,
    required this.address,
  });

  factory AmbulanceModel.fromJson(Map<String, dynamic> json) {
    return AmbulanceModel(
      id: json['id'],
      vehicleNumber: json['vehicle_number'],
      phoneNumber: json['phone_number'],
      address: json['address'],
    );
  }
}
