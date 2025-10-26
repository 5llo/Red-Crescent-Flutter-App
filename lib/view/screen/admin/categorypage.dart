import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:red_crescent/controller/admin/adminusercontroller.dart';
import 'package:red_crescent/core/class/handlingdataview.dart';
import 'package:red_crescent/core/constant/color.dart';
import 'package:red_crescent/data/model/admin/user.dart';

class AdminUsersPage extends StatelessWidget {
  const AdminUsersPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(UserController());

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("المستخدمون"),
          centerTitle: true,
          backgroundColor: AppColor.primary,
        ),
        body: GetBuilder<UserController>(
          builder: (_) {
            return Handlingdataview(
              statusrequest: controller.statusRequest,
              widget: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: controller.users.length,
                itemBuilder: (context, index) {
                  final user = controller.users[index];
                  return _userCard(controller, user);
                },
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _userCard(UserController controller, UserModel user) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 3,
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // الاسم والبريد
            Row(
              children: [
                const Icon(Icons.person, color: AppColor.primary, size: 20),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(user.fullName,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, color: AppColor.primary)),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Row(
              children: [
                const Icon(Icons.email, color: Colors.blue, size: 18),
                const SizedBox(width: 6),
                Expanded(child: Text("البريد: ${user.email}")),
              ],
            ),
            if (user.phoneNumber != null) ...[
              const SizedBox(height: 6),
              Row(
                children: [
                  const Icon(Icons.phone, color: Colors.green, size: 18),
                  const SizedBox(width: 6),
                  Text("الهاتف: ${user.phoneNumber}"),
                ],
              ),
            ],
            const SizedBox(height: 6),
            Row(
              children: [
                const Icon(Icons.category, color: Colors.orange, size: 18),
                const SizedBox(width: 6),
                Text("الفئة: ${user.category ?? "غير محددة"}"),
              ],
            ),

            // زر تعديل الفئة
            Align(
              alignment: Alignment.centerRight,
              child: IconButton(
                icon: const Icon(Icons.edit, color: AppColor.primary),
                onPressed: () => _editCategoryDialog(controller, user),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _editCategoryDialog(UserController controller, UserModel user) {
    String? selectedCategory = user.category;

    Get.dialog(
      AlertDialog(
        title: const Text("تعديل الفئة"),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        content: DropdownButtonFormField<String>(
          value: selectedCategory,
          decoration: const InputDecoration(labelText: "اختر الفئة"),
          items: ["A", "B", "C"]
              .map((cat) => DropdownMenuItem(
                    value: cat,
                    child: Text(cat),
                  ))
              .toList(),
          onChanged: (val) {
            selectedCategory = val;
          },
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text("إلغاء", style: TextStyle(color: Colors.redAccent)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: AppColor.primary),
            onPressed: () {
              if (selectedCategory != null) {
                controller.updateUserCategory(user.id, selectedCategory!);
                Get.back();
              }
            },
            child: const Text("حفظ", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
