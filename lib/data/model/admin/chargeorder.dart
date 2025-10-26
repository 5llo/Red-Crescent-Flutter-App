class ChargeOrderModel {
  final int id;
  final String userName;
  final double amount;
  final String processNumber;
  final String paymentType;
  final String status;
  final String createdAt;

  ChargeOrderModel({
    required this.id,
    required this.userName,
    required this.amount,
    required this.processNumber,
    required this.paymentType,
    required this.status,
    required this.createdAt,
  });

  factory ChargeOrderModel.fromJson(Map<String, dynamic> json) {
    return ChargeOrderModel(
      id: json['id'],
      userName: json['user_name'],
      amount: double.tryParse(json['amount'].toString()) ?? 0.0,
      processNumber: json['process_number'],
      paymentType: json['process_type'],
      status: json['status'],
      createdAt: json['created_at'],
    );
  }
}
