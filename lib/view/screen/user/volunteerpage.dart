// volunteer_page.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:red_crescent/controller/user/volunteercontroller.dart';
import 'package:red_crescent/core/class/handlingdataview.dart';
import 'package:red_crescent/core/constant/color.dart';
import 'package:red_crescent/data/model/user/volunteer_model.dart';

class VolunteerPage extends StatelessWidget {
  const VolunteerPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(VolunteerController());

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: AppColor.primary,
          title: const Text(
            "المتطوعين",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
        ),
        body: GetBuilder<VolunteerController>(
          builder: (_) {
            return Handlingdataview(
              statusrequest: controller.statusRequest,
              widget: Column(
                children: [
                  Expanded(
                    child: ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: controller.volunteers.length,
                      itemBuilder: (context, index) {
                        final volunteer = controller.volunteers[index];
                        return _volunteerCard(context, volunteer, controller);
                      },
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColor.primary,
                        minimumSize: const Size.fromHeight(50),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      icon: const Icon(Icons.add, color: Colors.white),
                      label: const Text(
                        "إضافة متطوع جديد",
                        style: TextStyle(fontSize: 16, color: Colors.white),
                      ),
                      onPressed: () => _showVolunteerDialog(context, controller),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

Widget _volunteerCard(BuildContext context, VolunteerModel volunteer, VolunteerController controller) {
  return Card(
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    elevation: 5,
   // margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _fieldRow(Icons.badge, "الاسم", volunteer.name),
          _fieldRow(Icons.email, "البريد", volunteer.email),
          _fieldRow(Icons.phone, "الهاتف", volunteer.phone),
          _fieldRow(Icons.location_on, "العنوان", volunteer.address),
          _fieldRow(Icons.work, "المهارات", volunteer.skills),
          _fieldRow(Icons.favorite, "الدافع", volunteer.motivation),
          _fieldRow(Icons.cake, "العمر", volunteer.age),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              IconButton(
                icon: const Icon(Icons.edit, color: AppColor.primary),
                onPressed: () => _showVolunteerDialog(context, controller, volunteer: volunteer),
              ),
              IconButton(
                icon: const Icon(Icons.delete, color: Colors.red),
                onPressed: () => _confirmDelete(context, controller, volunteer),
              ),
            ],
          ),
        ],
      ),
    ),
  );
}

// helper function for a row
Widget _fieldRow(IconData icon, String label, String value) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 20, color: AppColor.primary),
        const SizedBox(width: 8),
        Text(
          "$label: ",
          style: const TextStyle(fontWeight: FontWeight.bold, color: AppColor.primary),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(color: Colors.black87),
          ),
        ),
      ],
    ),
  );
}


  void _showVolunteerDialog(BuildContext context, VolunteerController controller, {VolunteerModel? volunteer}) {
    final nameController = TextEditingController(text: volunteer?.name ?? '');
    final emailController = TextEditingController(text: volunteer?.email ?? '');
    final phoneController = TextEditingController(text: volunteer?.phone ?? '');
    final addressController = TextEditingController(text: volunteer?.address ?? '');
    final skillsController = TextEditingController(text: volunteer?.skills ?? '');
    final motivationController = TextEditingController(text: volunteer?.motivation ?? '');
    final ageController = TextEditingController(text: volunteer?.age ?? '');

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(builder: (context, setStateDialog) {
          return AlertDialog(
            title: Text(volunteer != null ? "تعديل المتطوع" : "إضافة متطوع جديد"),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            content: SingleChildScrollView(
              child: Column(
                children: [
                  TextField(controller: nameController, decoration: const InputDecoration(labelText: "الاسم"), keyboardType: TextInputType.text),
                  const SizedBox(height: 8),
                  TextField(controller: emailController, decoration: const InputDecoration(labelText: "البريد الإلكتروني"), keyboardType: TextInputType.emailAddress),
                  const SizedBox(height: 8),
                  TextField(controller: phoneController, decoration: const InputDecoration(labelText: "الهاتف"), keyboardType: TextInputType.phone),
                  const SizedBox(height: 8),
                  TextField(controller: addressController, decoration: const InputDecoration(labelText: "العنوان"), keyboardType: TextInputType.text),
                  const SizedBox(height: 8),
                  TextField(controller: skillsController, decoration: const InputDecoration(labelText: "المهارات"), keyboardType: TextInputType.text),
                  const SizedBox(height: 8),
                  TextField(controller: motivationController, decoration: const InputDecoration(labelText: "الدافع"), keyboardType: TextInputType.text),
                  const SizedBox(height: 8),
                  TextField(controller: ageController, decoration: const InputDecoration(labelText: "العمر"), keyboardType: TextInputType.number),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("إلغاء", style: TextStyle(color: Colors.red)),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: AppColor.primary),
                onPressed: () async {
                  VolunteerModel newVolunteer = VolunteerModel(
                    id: volunteer?.id,
                    name: nameController.text,
                    email: emailController.text,
                    phone: phoneController.text,
                    address: addressController.text,
                    skills: skillsController.text,
                    motivation: motivationController.text,
                    age: ageController.text,
                  );

                  Navigator.pop(context); // اغلاق البوب اب فوراً

                  bool success = await controller.createOrUpdateVolunteer(newVolunteer);


                  if (success) {
                    Get.snackbar("تم بنجاح", "تم حفظ المتطوع بنجاح",
                        snackPosition: SnackPosition.BOTTOM,
                        backgroundColor: Colors.green,
                        colorText: Colors.white);
                  } else {
                    Get.snackbar("خطأ", "فشل حفظ المتطوع",
                        snackPosition: SnackPosition.BOTTOM,
                        backgroundColor: Colors.red,
                        colorText: Colors.white);
                  }
                },
                child: const Text("حفظ", style: TextStyle(color: Colors.white)),
              ),
            ],
          );
        });
      },
    );
  }

  void _confirmDelete(BuildContext context, VolunteerController controller, VolunteerModel volunteer) {
    if (volunteer.id == null) {
      Get.snackbar("خطأ", "لا يمكن حذف متطوع بدون معرف",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white);
      return;
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("تأكيد الحذف"),
        content: const Text("هل أنت متأكد من حذف هذا المتطوع؟"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("إلغاء", style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () async {
              Navigator.pop(context); // اغلاق البوب اب أولاً

              bool success = await controller.deleteVolunteer(volunteer.id!.toString());

          

              if (success) {
                Get.snackbar("تم الحذف", "تم حذف المتطوع بنجاح",
                    snackPosition: SnackPosition.BOTTOM,
                    backgroundColor: Colors.green,
                    colorText: Colors.white);
              } else {
                Get.snackbar("خطأ", "فشل حذف المتطوع",
                    snackPosition: SnackPosition.BOTTOM,
                    backgroundColor: Colors.red,
                    colorText: Colors.white);
              }
            },
            child: const Text("حذف", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
