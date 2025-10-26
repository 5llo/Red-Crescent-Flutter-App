import 'package:flutter/material.dart';
import 'package:red_crescent/core/constant/color.dart';

class DoctorDetailsPage extends StatelessWidget {
  final String name;
  final String specialty;
  final String medicalPoint;
  final String address;

  const DoctorDetailsPage({
    super.key,
    required this.name,
    required this.specialty,
    required this.medicalPoint,
    required this.address,
  });

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: AppColor.primary,
          title: const Text("تفاصيل الطبيب", style: TextStyle(color: Colors.white)),
          centerTitle: true,
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(name,
                  style: const TextStyle(
                      fontSize: 22, fontWeight: FontWeight.bold, color: AppColor.primary)),
              const SizedBox(height: 12),
              Row(
                children: [
                  const Icon(Icons.medical_services, color: AppColor.primary),
                  const SizedBox(width: 8),
                  Text("التخصص: $specialty", style: const TextStyle(fontSize: 16)),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  const Icon(Icons.local_hospital, color: AppColor.primary),
                  const SizedBox(width: 8),
                  Text("النقطة الطبية: $medicalPoint", style: const TextStyle(fontSize: 16)),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  const Icon(Icons.location_on, color: AppColor.primary),
                  const SizedBox(width: 8),
                  Expanded(child: Text("العنوان: $address", style: const TextStyle(fontSize: 16))),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
