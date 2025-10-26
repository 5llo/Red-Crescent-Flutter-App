class MealReservation {
  final int id;
  final String name;
  final String roomNumber;
  final String orderNumber;
  final int personCount;
  final String amount;
  final DateTime reservedAt;
  String status; // Keep for your UI logic if needed

  MealReservation({
    required this.id,
    required this.name,
    required this.roomNumber,
    required this.orderNumber,
    required this.personCount,
    required this.amount,
    required this.reservedAt,
    this.status = 'حجز',
  });

  factory MealReservation.fromJson(Map<String, dynamic> json) {
    return MealReservation(
      id: json['id'],
      name: json['name'],
      roomNumber: json['room_number'],
      orderNumber: json['order_number'],
      personCount: json['number_of_person'],
      amount: json['amount'],
      reservedAt: DateTime.parse(json['reserved_at']),
      status: 'حجز', // Default or get from json if you have it
    );
  }
}
