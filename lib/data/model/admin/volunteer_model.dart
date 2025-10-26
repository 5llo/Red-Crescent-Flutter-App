class VolunteerModel {
  final int id;
  final String name;
  final String? email;
  final String? phone;
  final String? address;
  final String? skills;
  final String? motivation;
  final int? age;
  final String? createdAt;

  VolunteerModel({
    required this.id,
    required this.name,
    this.email,
    this.phone,
    this.address,
    this.skills,
    this.motivation,
    this.age,
    this.createdAt,
  });

  factory VolunteerModel.fromJson(Map<String, dynamic> json) {
    return VolunteerModel(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      phone: json['phone'],
      address: json['address'],
      skills: json['skills'],
      motivation: json['motivation'],
      age: json['age'],
      createdAt: json['created_at'],
    );
  }
}
