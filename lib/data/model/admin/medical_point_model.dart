class MedicalPointModel {
  final int id;
  final String name;
  final String address;

  MedicalPointModel({
    required this.id,
    required this.name,
    required this.address,
  });

  factory MedicalPointModel.fromJson(Map<String, dynamic> json) {
    return MedicalPointModel(
      id: json['id'],
      name: json['name'] ?? "غير محدد",
      address: json['address'] ?? "غير محدد",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
      "address": address,
    };
  }
}
