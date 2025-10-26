class RoomReservationModel {
  final int reserveId;
  final int roomId;
  final String roomNumber;
  final String status; // "حجز" أو "مؤكدة"
  final double price;
  final DateTime reservedAt;

  RoomReservationModel({
    required this.reserveId,
    required this.roomId,
    required this.roomNumber,
    required this.status,
    required this.price,
    required this.reservedAt,
  });

  factory RoomReservationModel.fromJson(Map<String, dynamic> json) {
    return RoomReservationModel(
      reserveId: json['reserve_id'],
      roomId: json['room_id'],
      roomNumber: json['room_number'],
      status: json['type'],
      price: double.tryParse(json['price'].toString()) ?? 0.0,
      reservedAt: DateTime.parse(json['reserved_at']),
    );
  }
}
