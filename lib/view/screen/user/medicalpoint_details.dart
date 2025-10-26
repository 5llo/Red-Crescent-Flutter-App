import 'package:flutter/material.dart';
import 'package:red_crescent/core/constant/color.dart';

class MedicalPointDetailsPage extends StatelessWidget {
  final String name;
  final String address;
  final String imgPath;
  final List<Map<String, String>> doctors;

  const MedicalPointDetailsPage({
    super.key,
    required this.name,
    required this.address,
    required this.imgPath,
    required this.doctors,
  });

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: AppColor.primary,
          elevation: 0,
          title: Text(name, style: const TextStyle(color: Colors.white)),
          centerTitle: true,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // صورة المركز مع تدرج خفيف
              SizedBox(
                height: 200,
                width: double.infinity,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.asset(imgPath, fit: BoxFit.cover),
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Colors.black.withOpacity(0.25), Colors.transparent],
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(name,
                        style: const TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold, color: AppColor.primary)),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(Icons.location_on, size: 16, color: Colors.grey),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(address,
                              style: const TextStyle(fontSize: 14, color: Colors.grey)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    const Text("الأطباء:",
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold, color: AppColor.primary)),
                    const SizedBox(height: 8),
                    ...doctors.map((doctor) => Card(
                          elevation: 3,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          margin: const EdgeInsets.only(bottom: 12),
                          child: ListTile(
                            leading: const Icon(Icons.person, color: AppColor.primary),
                            title: Text(doctor['name'] ?? '',
                                style: const TextStyle(fontWeight: FontWeight.w600)),
                            subtitle: Text(doctor['specialty'] ?? ''),
                          ),
                        )),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
