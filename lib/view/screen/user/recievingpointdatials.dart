import 'package:flutter/material.dart';
import 'package:red_crescent/core/constant/color.dart';

class ReceivingPointDetailsPage extends StatelessWidget {
  final String name;
  final String openTime;
  final String closeTime;
  final String address;

  const ReceivingPointDetailsPage({
    super.key,
    required this.name,
    required this.openTime,
    required this.closeTime,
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
          title: const Text("تفاصيل نقطة الاستقبال", style: TextStyle(color: Colors.white)),
          centerTitle: true,
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(name, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColor.primary)),
              const SizedBox(height: 16),
              Row(
                children: [
                  const Icon(Icons.access_time, color: AppColor.primary),
                  const SizedBox(width: 8),
                  Text("وقت الفتح: $openTime", style: const TextStyle(fontSize: 16)),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  const Icon(Icons.access_time, color: AppColor.primary),
                  const SizedBox(width: 8),
                  Text("وقت الإغلاق: $closeTime", style: const TextStyle(fontSize: 16)),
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
