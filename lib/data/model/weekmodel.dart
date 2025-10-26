class WeekModel {
  final String date;
  final String time;
  final String subject;

  WeekModel({required this.date, required this.time, required this.subject});

factory WeekModel.fromJson(Map<String, dynamic> json) {
  return WeekModel(
    date: json['date'] ?? '',
    time: json['time'] ?? '',
    subject: json['subject'] ?? '',
  );
}
@override
  String toString() {
    return '📚 Subject: $subject | 🕒 Time: $time | 📅 Date: $date';
  }
}