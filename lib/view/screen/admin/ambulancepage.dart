import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:red_crescent/controller/admin/ambulancecontroller.dart';
import 'package:red_crescent/core/class/handlingdataview.dart';
import 'package:red_crescent/core/constant/color.dart';
import 'package:red_crescent/data/model/admin/ambulancemodel.dart';

class AmbulanceAdminPage extends StatelessWidget {
  const AmbulanceAdminPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AmbulanceController());

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("سيارات الإسعاف"),
          centerTitle: true,
          backgroundColor: AppColor.primary,
        ),
        floatingActionButton: FloatingActionButton(
          backgroundColor: AppColor.primary,
          onPressed: () => _showAmbulanceDialog(controller),
          child: const Icon(Icons.add, color: Colors.white),
        ),
        body: GetBuilder<AmbulanceController>(
          builder: (_) {
            return Handlingdataview(
              statusrequest: controller.statusRequest,
              widget: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: controller.ambulances.length,
                itemBuilder: (context, index) {
                  final ambulance = controller.ambulances[index];
                  return _ambulanceCard(controller, ambulance);
                },
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _ambulanceCard(AmbulanceController controller, AmbulanceModel ambulance) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 3,
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(children: [
              const Icon(Icons.local_hospital, color: AppColor.primary, size: 20),
              const SizedBox(width: 6),
              Expanded(
                child: Text(ambulance.vehicleNumber,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, color: AppColor.primary)),
              ),
            ]),
            const SizedBox(height: 6),
            Row(children: [
              const Icon(Icons.phone, color: Colors.green, size: 18),
              const SizedBox(width: 6),
              Text("الهاتف: ${ambulance.phoneNumber}"),
            ]),
            const SizedBox(height: 6),
            Row(children: [
              const Icon(Icons.location_on, color: Colors.orange, size: 18),
              const SizedBox(width: 6),
              Expanded(child: Text("الموقع الحالي: ${ambulance.address}")),
            ]),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                IconButton(
                  icon: const Icon(Icons.edit, color: AppColor.primary, size: 20),
                  onPressed: () => _showAmbulanceDialog(controller, editAmbulance: ambulance),
                ),
                IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red, size: 20),
                  onPressed: () => _confirmDelete(controller, ambulance.id!),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// 🔔 تأكيد الحذف
  void _confirmDelete(AmbulanceController controller, int ambulanceId) {
    Get.dialog(
      AlertDialog(
        title: const Text("تأكيد الحذف"),
        content: const Text("هل أنت متأكد أنك تريد حذف سيارة الإسعاف هذه؟"),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text("إلغاء", style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              controller.deleteAmbulance(ambulanceId);
              Get.back();
            },
            child: const Text("نعم، حذف", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  /// إضافة أو تعديل سيارة إسعاف
  void _showAmbulanceDialog(AmbulanceController controller,
      {AmbulanceModel? editAmbulance}) {
    final nameController = TextEditingController(text: editAmbulance?.vehicleNumber ?? '');
    final phoneController = TextEditingController(text: editAmbulance?.phoneNumber ?? '');
    final locationController = TextEditingController(text: editAmbulance?.address ?? '');

    Get.dialog(
      AlertDialog(
        title: Text(editAmbulance != null ? "تعديل سيارة إسعاف" : "إضافة سيارة إسعاف"),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        content: SingleChildScrollView(
          child: Column(
            children: [
              TextField(controller: nameController, decoration: const InputDecoration(labelText: "اسم السيارة")),
              TextField(controller: phoneController, decoration: const InputDecoration(labelText: "رقم الهاتف"), keyboardType: TextInputType.phone),
              TextField(controller: locationController, decoration: const InputDecoration(labelText: "الموقع الحالي")),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Get.back(), child: const Text("إلغاء", style: TextStyle(color: Colors.redAccent))),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: AppColor.primary),
            onPressed: () {
              if (editAmbulance != null) {
                controller.updateAmbulance(
                    editAmbulance.id!, nameController.text, phoneController.text, locationController.text);
              } else {
                controller.addAmbulance(
                    nameController.text, phoneController.text, locationController.text);
              }
              Get.back();
            },
            child: const Text("حفظ", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
