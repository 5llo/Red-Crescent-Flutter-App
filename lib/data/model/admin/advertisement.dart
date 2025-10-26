class Advertisement {
  final int roomId;
  final String title;
  final String description;

  Advertisement({
    required this.roomId,
    required this.title,
    required this.description,
  });

  factory Advertisement.fromJson(Map<String, dynamic> json) {
    return Advertisement(
      roomId: json['id'],
      title: json['title'],
      description: json['description'],
    );
  }
}
