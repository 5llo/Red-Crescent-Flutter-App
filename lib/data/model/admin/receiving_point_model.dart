class ReceivingPointModel {
  final int id;
  final String name;
  final String openTime;
  final String closeTime;
  final String address;
  final String? deletedAt;
  final String? createdAt;
  final String? updatedAt;

  ReceivingPointModel({
    required this.id,
    required this.name,
    required this.openTime,
    required this.closeTime,
    required this.address,
    this.deletedAt,
    this.createdAt,
    this.updatedAt,
  });

  factory ReceivingPointModel.fromJson(Map<String, dynamic> json) {
    return ReceivingPointModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      openTime: json['open_time'] ?? '',
      closeTime: json['close_time'] ?? '',
      address: json['address'] ?? '',
      deletedAt: json['deleted_at'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }
}
