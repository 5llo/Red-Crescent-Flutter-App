import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:red_crescent/controller/user/profilecontroller.dart';
import 'package:red_crescent/core/class/handlingdataview.dart';
import 'package:red_crescent/core/constant/color.dart';
import 'package:red_crescent/core/constant/routes.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProfileController());

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.grey.shade100,
        appBar: AppBar(
          backgroundColor: AppColor.primary,
          title: const Text(
            "معلوماتي",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
          actions: [
            // Edit/Save button
            GetBuilder<ProfileController>(
              builder: (controller) {
                return IconButton(
                  icon: Icon(
                    controller.isEditing ? Icons.check : Icons.edit,
                    color: Colors.white,
                  ),
                  tooltip: controller.isEditing ? "حفظ التعديلات" : "تعديل",
                  onPressed: () async {
                    if (controller.isEditing) {
                      final success = await controller.updateProfile();
                      if (success) {
                        Get.snackbar("نجاح", "تم تحديث معلوماتك بنجاح",
                            backgroundColor: Colors.green, colorText: Colors.white);
                      } else {
                        Get.snackbar("خطأ", "فشل تحديث المعلومات",
                            backgroundColor: Colors.red, colorText: Colors.white);
                      }
                    } else {
                      controller.toggleEditing();
                     
                    }
                  },
                );
              },
            ),

            // Logout button
            IconButton(
              icon: const Icon(Icons.logout, color: Colors.white),
              tooltip: "تسجيل الخروج",
              onPressed: () => _confirmLogout(context),
            ),
          ],
        ),
        body: GetBuilder<ProfileController>(
          builder: (_) {
            return Handlingdataview(
              statusrequest: controller.statusRequest,
              widget: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Profile Picture
                    Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.15),
                            blurRadius: 10,
                            offset: const Offset(0, 6),
                          )
                        ],
                      ),
                      child: const CircleAvatar(
                        radius: 55,
                        backgroundColor: AppColor.primary,
                        child: Icon(Icons.person, size: 65, color: Colors.white),
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Name + Email
                    Text(controller.user?.name ?? "غير محدد",
                        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    Text(controller.user?.email ?? "غير محدد",
                        style: const TextStyle(fontSize: 14, color: Colors.grey)),
                    const SizedBox(height: 25),

                    // Editable Fields
                    _buildTextField("الاسم", controller.nameController, controller.isEditing),
                    _buildTextField("رقم الهاتف", controller.phoneController, controller.isEditing),
                    _buildTextField("العنوان", controller.addressController, controller.isEditing),
                    const SizedBox(height: 25),

                    // Category box
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.shade300,
                            blurRadius: 6,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text("الفئة الخاصة بك: ",
                              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                          Text(
                            (controller.user?.category ?? "").isNotEmpty
                                ? controller.user!.category!
                                : "غير محدد",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: _categoryColor(controller.user?.category),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildTextField(String label, TextEditingController controller, bool isEnabled) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: TextField(
        controller: controller,
        enabled: isEnabled,
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: isEnabled ? Colors.white : Colors.grey.shade100,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  Color _categoryColor(String? category) {
    switch (category) {
      case "A":
        return Colors.green;
      case "B":
        return Colors.blue;
      case "C":
        return Colors.orange;
      case "D":
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  void _confirmLogout(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("تسجيل الخروج"),
          content: const Text("هل أنت متأكد أنك تريد تسجيل الخروج؟"),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("إلغاء", style: TextStyle(color: Colors.grey)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: () async {
                final prefs = await SharedPreferences.getInstance();
                await prefs.clear();
                Navigator.pop(context);
                Get.offAllNamed(AppRoute.login);
              },
              child: const Text("تسجيل الخروج",style: TextStyle(color: Colors.white),),
            ),
          ],
        );
      },
    );
  }
}
