import 'package:flutter/material.dart';

class ReverseInfo {
  final String userName;
  final String status;
  final String reservedAt;

  ReverseInfo({
    required this.userName,
    required this.status,
    required this.reservedAt,
  });

  factory ReverseInfo.fromJson(Map<String, dynamic> json) {
    return ReverseInfo(
      userName: json['user_name'] ?? '',
      status: json['status-of-rev'] ?? '',
      reservedAt: json['reserved_at'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'user_name': userName,
      'status-of-rev': status,
      'reserved_at': reservedAt,
    };
  }
}

class RoomModel {
  final int id;
  final String roomNumber;
  final int type;
  final double pricePerNight;
  final String location;
  final bool isReserved;
  final List<String> images;
  final ReverseInfo? reverseInfo;

  RoomModel({
    required this.id,
    required this.roomNumber,
    required this.type,
    required this.pricePerNight,
    required this.location,
    required this.isReserved,
    required this.images,
    this.reverseInfo,
  });

  factory RoomModel.fromJson(Map<String, dynamic> json) {
    return RoomModel(
      id: json['id'],
      roomNumber: json['room_number'],
      type: json['type'],
      pricePerNight: (json['price'] is String
          ? double.tryParse(json['price']) ?? 0.0
          : (json['price'] as num).toDouble()),
      location: json['location'],
      isReserved: json['status'] == 'محجوزة' || json['isReserved'] == true,
      images: List<String>.from(json['images'] ?? []),
      reverseInfo: json['reverse_info'] != null
          ? ReverseInfo.fromJson(json['reverse_info'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'room_number': roomNumber,
      'type': type,
      'price': pricePerNight,
      'location': location,
      'status': isReserved ? 'محجوزة' : 'متاحة',
      'images': images,
      'reverse_info': reverseInfo?.toJson(),
    };
  }

  RoomModel copyWith({
    int? id,
    String? roomNumber,
    int? type,
    double? pricePerNight,
    String? location,
    bool? isReserved,
    List<String>? images,
    ReverseInfo? reverseInfo,
  }) {
    return RoomModel(
      id: id ?? this.id,
      roomNumber: roomNumber ?? this.roomNumber,
      type: type ?? this.type,
      pricePerNight: pricePerNight ?? this.pricePerNight,
      location: location ?? this.location,
      isReserved: isReserved ?? this.isReserved,
      images: images ?? this.images,
      reverseInfo: reverseInfo ?? this.reverseInfo,
    );
  }

  // Helper method to get room status text
  String get statusText {
    if (!isReserved) return 'متاحة';
    if (reverseInfo == null) return 'محجوزة';
    return reverseInfo!.status == 'مؤكدة' ? 'مؤكدة' : 'محجوزة';
  }

  // Helper method to get room status color
  Color get statusColor {
    if (!isReserved) return Colors.green;
    if (reverseInfo == null) return Colors.orange;
    return reverseInfo!.status == 'مؤكدة' ? Colors.red : Colors.orange;
  }
}