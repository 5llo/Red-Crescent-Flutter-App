class MedicalPointModel {
  int id;
  String name;
  String address;
  List<DoctorModel> doctors;

  MedicalPointModel({
    required this.id,
    required this.name,
    required this.address,
    required this.doctors,
  });

  factory MedicalPointModel.fromJson(Map<String, dynamic> json) {
    return MedicalPointModel(
      id: json['id'],
      name: json['name'],
      address: json['address'],
      doctors: (json['doctors'] as List)
          .map((d) => DoctorModel.fromJson(d))
          .toList(),
    );
  }
}

class DoctorModel {
  int id;
  String name;
  String specialis;

  DoctorModel({
    required this.id,
    required this.name,
    required this.specialis,
  });

  factory DoctorModel.fromJson(Map<String, dynamic> json) {
    return DoctorModel(
      id: json['id'],
      name: json['name'],
      specialis: json['specialis'],
    );
  }
}
