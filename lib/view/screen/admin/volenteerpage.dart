import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:red_crescent/controller/admin/volunteeradmincontorller.dart';
import 'package:red_crescent/core/class/handlingdataview.dart';
import 'package:red_crescent/core/constant/color.dart';
import 'package:red_crescent/data/model/admin/volunteer_model.dart';

class AdminVolunteersPage extends StatelessWidget {
  const AdminVolunteersPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(VolunteerController());

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: AppColor.primary,
          title: const Text(
            "المتطوعون",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
        ),
        body: GetBuilder<VolunteerController>(
          builder: (_) {
            return Handlingdataview(
              statusrequest: controller.statusRequest,
              widget: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: controller.volunteers.length,
                itemBuilder: (context, index) {
                  final volunteer = controller.volunteers[index];
                  return _volunteerCard(controller, volunteer);
                },
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _volunteerCard(VolunteerController controller, VolunteerModel volunteer) {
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
              const Icon(Icons.person, color: AppColor.primary, size: 20),
              const SizedBox(width: 6),
              Expanded(
                child: Text(volunteer.name,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, color: AppColor.primary)),
              ),
            ]),
            const SizedBox(height: 6),
            Row(children: [
              const Icon(Icons.email, color: Colors.blue, size: 18),
              const SizedBox(width: 6),
              Text(volunteer.email ?? ''),
            ]),
            const SizedBox(height: 6),
            Row(children: [
              const Icon(Icons.phone, color: Colors.green, size: 18),
              const SizedBox(width: 6),
              Text(volunteer.phone ?? ''),
            ]),
            const SizedBox(height: 6),
            Row(children: [
              const Icon(Icons.location_on, color: Colors.orange, size: 18),
              const SizedBox(width: 6),
              Text(volunteer.address ?? ''),
            ]),
            const SizedBox(height: 6),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                IconButton(
                  icon: const Icon(Icons.info_outline, color: AppColor.primary),
                  onPressed: () => _showVolunteerDetails(Get.context!, volunteer),
                ),
                IconButton(
                  icon: const Icon(Icons.edit, color: Colors.blue, size: 20),
                  onPressed: () => _editVolunteer(Get.context!, controller, volunteer),
                ),
                IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red, size: 20),
                  onPressed: () => _confirmDelete(Get.context!, controller, volunteer.id!),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showVolunteerDetails(BuildContext context, VolunteerModel volunteer) {
    final List<Map<String, String>> detailsFields = [
      {"label": "الاسم", "value": volunteer.name},
      {"label": "البريد الإلكتروني", "value": volunteer.email ?? ''},
      {"label": "الهاتف", "value": volunteer.phone ?? ''},
      {"label": "العمر", "value": volunteer.age?.toString() ?? ''},
      {"label": "العنوان", "value": volunteer.address ?? ''},
      {"label": "المهارات", "value": volunteer.skills ?? ''},
      {"label": "الدافع", "value": volunteer.motivation ?? ''},
      // {"label": "تاريخ التسجيل", "value": volunteer.createdAt ?? ''},
    ];

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("تفاصيل المتطوع"),
          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: detailsFields
                  .map((field) => Padding(
                        padding: const EdgeInsets.only(bottom: 6),
                        child: Row(
                          children: [
                            const Icon(Icons.info_outline, size: 18, color: AppColor.primary),
                            const SizedBox(width: 6),
                            Text("${field['label']}: ",
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold, color: AppColor.primary)),
                            Flexible(child: Text(field['value']!)),
                          ],
                        ),
                      ))
                  .toList(),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("إغلاق", style: TextStyle(color: AppColor.primary)),
            ),
          ],
        );
      },
    );
  }

  void _editVolunteer(BuildContext context, VolunteerController controller, VolunteerModel volunteer) {
    final nameController = TextEditingController(text: volunteer.name);
    final emailController = TextEditingController(text: volunteer.email ?? '');
    final phoneController = TextEditingController(text: volunteer.phone ?? '');
    final addressController = TextEditingController(text: volunteer.address ?? '');
    final skillsController = TextEditingController(text: volunteer.skills ?? '');
    final motivationController = TextEditingController(text: volunteer.motivation ?? '');
    final ageController = TextEditingController(text: volunteer.age?.toString() ?? '');

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("تعديل بيانات المتطوع"),
          content: SingleChildScrollView(
            child: Column(
              children: [
                _buildTextField("الاسم", nameController),
                _buildTextField("البريد الإلكتروني", emailController),
                _buildTextField("الهاتف", phoneController),
                _buildTextField("العمر", ageController, isNumber: true),
                _buildTextField("العنوان", addressController),
                _buildTextField("المهارات", skillsController),
                _buildTextField("الدافع", motivationController),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("إلغاء", style: TextStyle(color: Colors.red)),
            ),
            TextButton(
              onPressed: () {
                Map<String, dynamic> data = {
                  "name": nameController.text,
                  "email": emailController.text,
                  "phone": phoneController.text,
                  "age": int.tryParse(ageController.text) ?? volunteer.age,
                  "address": addressController.text,
                  "skills": skillsController.text,
                  "motivation": motivationController.text,
                };
                controller.updateVolunteer(volunteer.id!, data);
                Navigator.pop(context);
              },
              child: const Text("حفظ", style: TextStyle(color: AppColor.primary)),
            ),
          ],
        );
      },
    );
  }

  Widget _buildTextField(String label, TextEditingController controller,
      {bool isNumber = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: TextField(
        controller: controller,
        keyboardType: isNumber ? TextInputType.number : TextInputType.text,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
    );
  }

  void _confirmDelete(BuildContext context, VolunteerController controller, int id) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("تأكيد الحذف"),
          content: const Text("هل أنت متأكد أنك تريد حذف هذا المتطوع؟"),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("إلغاء", style: TextStyle(color: Colors.blueGrey)),
            ),
            TextButton(
              onPressed: () {
                controller.deleteVolunteer(id);
                Navigator.pop(context);
              },
              child: const Text("حذف", style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }
}
