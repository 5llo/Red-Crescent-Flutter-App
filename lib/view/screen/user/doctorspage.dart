import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:red_crescent/controller/user/doctorcontroller.dart';
import 'package:red_crescent/core/class/handlingdataview.dart';
import 'package:red_crescent/core/constant/color.dart';
import 'package:red_crescent/view/screen/user/doctordetailspage.dart';

class DoctorsPage extends StatelessWidget {
  const DoctorsPage({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(DoctorController());

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: AppColor.primary,
          title: const Text(
            "الأطباء",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
        ),
        body: GetBuilder<DoctorController>(
          builder: (controller) {
            return Handlingdataview(
              statusrequest: controller.statusRequest,
              widget: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: controller.doctors.length,
                itemBuilder: (context, index) {
                  final doctor = controller.doctors[index];
                  return _doctorCard(context, doctor);
                },
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _doctorCard(BuildContext context, doctor) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 3,
      margin: const EdgeInsets.only(bottom: 16),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => DoctorDetailsPage(
                name: doctor.name,
                specialty: doctor.specialis,
                medicalPoint: doctor.medicalPointName,
                address: doctor.medicalPointAddress,
              ),
            ),
          );
        },
        child: Container(
          height: 100,
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: AppColor.primary.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.medical_services, color: AppColor.primary, size: 40),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      doctor.name,
                      style: const TextStyle(
                          fontSize: 18, fontWeight: FontWeight.bold, color: AppColor.primary),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      doctor.specialis,
                      style: const TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios, size: 16, color: AppColor.primary),
            ],
          ),
        ),
      ),
    );
  }
}
