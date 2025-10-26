class UserModel {
  int? id;
  String? name;
  String? category;
  String? email;
  String? phone;
  String? address;

  UserModel({
    this.id,
    this.name,
    this.category,
    this.email,
    this.phone,
    this.address,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
        id: json['id'],
        name: json['full_name'] ?? 'غير محدد',
        category: json['category'] ?? 'غير محدد',
        email: json['email'] ?? 'غير محدد',
        phone: json['phone'],
        address: json['address'],
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name ?? '',
        'category': category ?? '',
        'email': email ?? '',
        'phone': phone ?? '',
        'address': address ?? '',
      };
}
