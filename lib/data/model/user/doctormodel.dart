class DoctorModel {
  int id;
  String name;
  String specialis;
  int medicalPointId;
  String medicalPointName;
  String medicalPointAddress;

  DoctorModel({
    required this.id,
    required this.name,
    required this.specialis,
    required this.medicalPointId,
    required this.medicalPointName,
    required this.medicalPointAddress,
  });

  factory DoctorModel.fromJson(Map<String, dynamic> json) {
    return DoctorModel(
      id: json['id'],
      name: json['name'],
      specialis: json['specialis'],
      medicalPointId: json['medical_point']['id'],
      medicalPointName: json['medical_point']['name'],
      medicalPointAddress: json['medical_point']['address'],
    );
  }
}
