class ReceivingScheduleModel {
  final int id;
   String ?receivingTime;
  final String personName;
  final int userId;
   int ?receivingPointId;
   String ?receivingPointName;
   String? receivingPointAddress;
   String ?openTime;
   String ?closeTime;

  ReceivingScheduleModel({
    required this.id,
     this.receivingTime,
    required this.personName,
    required this.userId,
     this.receivingPointId,
     this.receivingPointName,
     this.receivingPointAddress,
     this.openTime,
     this.closeTime,
  });

  factory ReceivingScheduleModel.fromJson(Map<String, dynamic> json) {
    return ReceivingScheduleModel(
      id: json['receiving_schedule_id'] ?? 0,
      receivingTime: json['receiving_time'] ?? "",
      personName: json['user']['full_name'] ?? json['user']['email'] ?? "غير معروف",
      userId: json['user']['id'] ?? 0,
      receivingPointId: json['receiving_point']['receiving_point_id'] ?? 0,
      receivingPointName: json['receiving_point']['name'] ?? "غير معروف",
      receivingPointAddress: json['receiving_point']['address'] ?? "غير معروف",
      openTime: json['receiving_point']['open_time'] ?? "غير معروف",
      closeTime: json['receiving_point']['close_time'] ?? "غير معروف",
    );
  }
}
