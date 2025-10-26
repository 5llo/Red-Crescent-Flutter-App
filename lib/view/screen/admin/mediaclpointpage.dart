import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:red_crescent/controller/admin/medicalpointcontroller.dart';
import 'package:red_crescent/core/class/handlingdataview.dart';
import 'package:red_crescent/core/constant/color.dart';

class MedicalPointsPage extends StatelessWidget {
  const MedicalPointsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(MedicalPointController());

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("النقاط الطبية"),
          centerTitle: true,
          backgroundColor: AppColor.primary,
        ),
        floatingActionButton: FloatingActionButton(
          backgroundColor: AppColor.primary,
          onPressed: () => _showMedicalPointDialog(controller),
          child: const Icon(Icons.add, color: Colors.white),
        ),
        body: GetBuilder<MedicalPointController>(
          builder: (controller) {
            return Handlingdataview(
                statusrequest: controller.statusRequest,
                widget: ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: controller.medicalPoints.length,
                  itemBuilder: (context, index) {
                    final point = controller.medicalPoints[index];
                    return Card(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16)),
                      elevation: 3,
                      margin: const EdgeInsets.only(bottom: 12),
                      child: ListTile(
                        contentPadding: const EdgeInsets.all(12),
                        leading: const Icon(Icons.local_hospital,
                            color: AppColor.primary, size: 30),
                        title: Text(point.name,
                            style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: AppColor.primary)),
                        subtitle: Text("العنوان: ${point.address}"),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.edit, color: Colors.blue),
                              onPressed: () => _showMedicalPointDialog(
                                controller,
                                editId: point.id,
                                name: point.name,
                                address: point.address,
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () =>
                                  _confirmDelete(context, controller, point.id),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ));
          },
        ),
      ),
    );
  }

  void _showMedicalPointDialog(MedicalPointController controller,
      {int? editId, String? name, String? address}) {
    final nameController = TextEditingController(text: name ?? '');
    final addressController = TextEditingController(text: address ?? '');

    Get.dialog(
      AlertDialog(
        title:
            Text(editId != null ? "تعديل النقطة الطبية" : "إضافة نقطة جديدة"),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: "اسم النقطة"),
            ),
            TextField(
              controller: addressController,
              decoration: const InputDecoration(labelText: "العنوان"),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child:
                const Text("إلغاء", style: TextStyle(color: Colors.redAccent)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: AppColor.primary),
            onPressed: () {
              if (editId != null) {
                Get.back();
                controller.updateMedicalPoint(
                    editId, nameController.text, addressController.text);
              } else {
                Get.back();
                controller.addMedicalPoint(
                    nameController.text, addressController.text);
              }
            },
            child: const Text("حفظ",
                style: TextStyle(color: Colors.white, fontSize: 16)),
          ),
        ],
      ),
    );
  }

  void _confirmDelete(
      BuildContext context, MedicalPointController controller, int id) {
    Get.dialog(
      AlertDialog(
        title: const Text("تأكيد الحذف"),
        content: const Text("هل أنت متأكد من حذف هذه النقطة الطبية؟"),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text("إلغاء", style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () async {
              Get.back();

              await controller.deleteMedicalPoint(id);
            },
            child: const Text("حذف", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
