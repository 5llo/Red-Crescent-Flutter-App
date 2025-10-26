class ReceivingSchedule {
  final int userId;
  final String userName;
   int? pointId;
  final String? pointName;
   String? receivingTime;

  ReceivingSchedule({
    required this.userId,
    required this.userName,
    this.pointId,
    this.pointName,
    this.receivingTime,
  });

  factory ReceivingSchedule.fromJson(Map<String, dynamic> json) {
    return ReceivingSchedule(
      userId: json['user_id'],
      userName: json['user_name'],
      pointId: json['point_id'],
      pointName: json['point_name'],
      receivingTime: json['receiving_time'],
    );
  }
}

class ReceivingPoint {
  final int id;
  final String name;

  ReceivingPoint({required this.id, required this.name});

  factory ReceivingPoint.fromJson(Map<String, dynamic> json) {
    return ReceivingPoint(id: json['id'], name: json['name']);
  }
}
