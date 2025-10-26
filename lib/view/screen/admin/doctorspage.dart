import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:red_crescent/controller/admin/doctorcontroller.dart';
import 'package:red_crescent/core/class/handlingdataview.dart';
import 'package:red_crescent/core/constant/color.dart';
import 'package:red_crescent/data/model/admin/doctormodel.dart';

class DoctorsAdminPage extends StatelessWidget {
  const DoctorsAdminPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(DoctorController());

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("الأطباء"),
          centerTitle: true,
          backgroundColor: AppColor.primary,
        ),
        floatingActionButton: FloatingActionButton(
          backgroundColor: AppColor.primary,
          onPressed: () => _showDoctorDialog(controller),
          child: const Icon(Icons.add, color: Colors.white),
        ),
        body: GetBuilder<DoctorController>(
          builder: (_) {
            return Handlingdataview(
              statusrequest: controller.statusRequest,
              widget: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: controller.doctors.length,
                itemBuilder: (context, index) {
                  final doctor = controller.doctors[index];
                  return Card(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16)),
                    elevation: 3,
                    margin: const EdgeInsets.only(bottom: 12),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Icon(Icons.person,
                                  color: AppColor.primary, size: 20),
                              const SizedBox(width: 6),
                              Text(doctor.name ?? '',
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: AppColor.primary)),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Row(
                            children: [
                              const Icon(Icons.medical_services,
                                  color: Colors.orange, size: 18),
                              const SizedBox(width: 6),
                              Expanded(
                                child:
                                    Text("التخصص: ${doctor.specialis ?? ''}"),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Row(
                            children: [
                              const Icon(Icons.local_hospital,
                                  color: Colors.green, size: 18),
                              const SizedBox(width: 6),
                              Expanded(
                                child: Text(
                                    "النقطة الطبية: ${doctor.medicalPoint?.name ?? 'غير محدد'} - ${doctor.medicalPoint?.address ?? ''}"),
                              ),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.edit,
                                    color: AppColor.primary, size: 20),
                                onPressed: () => _showDoctorDialog(
                                    controller, editDoctor: doctor),
                              ),
                              IconButton(
                                icon:
                                    const Icon(Icons.delete, color: Colors.red),
                                onPressed: () => _confirmDelete(
                                    context, controller, doctor.id!),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }

  void _showDoctorDialog(DoctorController controller,
      {DoctorModel? editDoctor}) {
    final nameController =
        TextEditingController(text: editDoctor?.name ?? '');
    final specialisController =
        TextEditingController(text: editDoctor?.specialis ?? '');
    int? selectedMedicalPointId = editDoctor?.medicalPointId;

    Get.dialog(
      AlertDialog(
        title: Text(editDoctor != null ? "تعديل الطبيب" : "إضافة طبيب"),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: "اسم الطبيب"),
            ),
            TextField(
              controller: specialisController,
              decoration: const InputDecoration(labelText: "التخصص"),
            ),
            DropdownButtonFormField<int>(
              value: selectedMedicalPointId,
              decoration: const InputDecoration(labelText: "اختر النقطة الطبية"),
              items: controller.medicalPoints
                  .map((e) => DropdownMenuItem(
                        value: e.id,
                        child: Text("${e.name} - ${e.address}"),
                      ))
                  .toList(),
              onChanged: (val) {
                selectedMedicalPointId = val;
              },
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text("إلغاء", style: TextStyle(color: Colors.redAccent)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: AppColor.primary),
            onPressed: () {
              if (nameController.text.isEmpty ||
                  specialisController.text.isEmpty ||
                  selectedMedicalPointId == null) {
                Get.snackbar("خطأ", "يرجى ملء جميع الحقول",
                    backgroundColor: Colors.red, colorText: Colors.white);
                return;
              }

              if (editDoctor != null) {
                controller.updateDoctor(
                  editDoctor.id!,
                  nameController.text,
                  specialisController.text,
                  selectedMedicalPointId!,
                );
              } else {
                controller.addDoctor(
                  nameController.text,
                  specialisController.text,
                  selectedMedicalPointId!,
                );
              }
              Get.back();
            },
            child: const Text("حفظ", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void _confirmDelete(
      BuildContext context, DoctorController controller, int id) {
    Get.dialog(
      AlertDialog(
        title: const Text("تأكيد الحذف"),
        content: const Text("هل أنت متأكد من حذف هذا الطبيب؟"),
        actions: [
          TextButton(onPressed: () => Get.back(), child: const Text("إلغاء")),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              controller.deleteDoctor(id);
              Get.back();
            },
            child: const Text("حذف", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
