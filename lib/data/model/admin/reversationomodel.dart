class ReservationModel {
  final int id;
  final String customerName;
  final String madeBy;
  final DateTime startDate;
  final DateTime endDate;
  final int numberOfPersons;
  final double tax;
  final DateTime createdAt;

  ReservationModel({
    required this.id,
    required this.customerName,
    required this.madeBy,
    required this.startDate,
    required this.endDate,
    required this.numberOfPersons,
    required this.tax,
    required this.createdAt,
  });

  factory ReservationModel.fromJson(Map<String, dynamic> json) {
    return ReservationModel(
      id: json['id'],
      customerName: json['orginalName'],
      madeBy: json['nameofmakeorder'],
      startDate: DateTime.parse(json['date_start']),
      endDate: DateTime.parse(json['date_end']),
      numberOfPersons: json['number_of_person'],
      tax: double.tryParse(json['tax'].toString()) ?? 0.0,
      createdAt: DateTime.parse(json['created_at']),
    );
  }
}