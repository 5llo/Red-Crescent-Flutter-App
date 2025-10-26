class MedicalPointModel {
  int? id;
  String? name;
  String? address;

  MedicalPointModel({this.id, this.name, this.address});

  factory MedicalPointModel.fromJson(Map<String, dynamic> json) {
    return MedicalPointModel(
      id: json['id'],
      name: json['name'],
      address: json['address'],
    );
  }
}

class DoctorModel {
  int? id;
  String? name;
  String? specialis;
  int? medicalPointId;
  MedicalPointModel? medicalPoint;

  DoctorModel({
    this.id,
    this.name,
    this.specialis,
    this.medicalPointId,
    this.medicalPoint,
  });

  factory DoctorModel.fromJson(Map<String, dynamic> json) {
    return DoctorModel(
      id: json['id'],
      name: json['name'],
      specialis: json['specialis'],
      medicalPointId: json['medical_point_id'],
      medicalPoint: json['medical_point'] != null
          ? MedicalPointModel.fromJson(json['medical_point'])
          : null,
    );
  }
}
