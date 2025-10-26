class VolunteerModel {
  int? id;
  String name;
  String email;
  String phone;
  String address;
  String skills;
  String motivation;
  String age;
  int? userId;

  VolunteerModel({
    this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.address,
    required this.skills,
    required this.motivation,
    required this.age,
    this.userId,
  });

  factory VolunteerModel.fromJson(Map<String, dynamic> json) => VolunteerModel(
        id: json['id'],
        name: json['name'],
        email: json['email'],
        phone: json['phone'],
        address: json['address'],
        skills: json['skills'],
        motivation: json['motivation'],
        age: json['age'].toString(),
        userId: json['user_id'],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "email": email,
        "phone": phone,
        "address": address,
        "skills": skills,
        "motivation": motivation,
        "age": age,
        "user_id": userId,
      };
}
