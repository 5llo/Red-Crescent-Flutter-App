class ReceivingPointModel {
  final int id;
  final String name;
  final String? address;
  final String? openTime;
  final String? closeTime;

  ReceivingPointModel({required this.id, required this.name, this.address, this.openTime, this.closeTime});

  factory ReceivingPointModel.fromJson(Map<String, dynamic> j) {
    return ReceivingPointModel(
      id: j['id'],
      name: j['name'] ?? 'بدون اسم',
      address: j['address'],
      openTime: j['open_time'],
      closeTime: j['close_time'],
    );
  }
}
