class MealOrderModel {
  final String requesterName;
  final String roomNumber;
  final String orderNumber;
  final int numberOfPersons;
  final double amountPaid;
  final DateTime orderDate;

  MealOrderModel({
    required this.requesterName,
    required this.roomNumber,
    required this.orderNumber,
    required this.numberOfPersons,
    required this.amountPaid,
    required this.orderDate,
  });

  factory MealOrderModel.fromJson(Map<String, dynamic> json) {
    return MealOrderModel(
      requesterName: json['name'],
      roomNumber: json['room_number'],
      orderNumber: json['order_number'],
      numberOfPersons: int.parse(json['number_of_person'].toString()),
      amountPaid: double.parse(json['amount'].toString()),
      orderDate: DateTime.parse(json['created_at']),
    );
  }
}
