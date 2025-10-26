class ReceivingPointModel {
  final int id;
  final String name;
  final String openTime;
  final String closeTime;
  final String address;

  ReceivingPointModel({
    required this.id,
    required this.name,
    required this.openTime,
    required this.closeTime,
    required this.address,
  });

  factory ReceivingPointModel.fromJson(Map<String, dynamic> json) {
    return ReceivingPointModel(
      id: json['receiving_point_id'],
      name: json['name'],
      openTime: json['open_time'],
      closeTime: json['close_time'],
      address: json['address'],
    );
  }
}
