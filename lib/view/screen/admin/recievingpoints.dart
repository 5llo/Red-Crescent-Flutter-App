import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:red_crescent/controller/admin/receiving_points_controller.dart';
import 'package:red_crescent/core/class/handlingdataview.dart';
import 'package:red_crescent/core/constant/color.dart';
import 'package:red_crescent/data/datasource/remote/admin/receiving_points_data.dart';
import 'package:red_crescent/core/class/crud.dart';
import 'package:red_crescent/data/model/admin/receiving_point_model.dart';

class ReceivingAdminPointsPage extends StatelessWidget {
  const ReceivingAdminPointsPage({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(ReceivingPointsController(ReceivingPointsData(Crud())));

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("نقاط الاستلام"),
          centerTitle: true,
          backgroundColor: AppColor.primary,
        ),
        body: GetBuilder<ReceivingPointsController>(
          builder: (controller) {
            return Handlingdataview(
                statusrequest: controller.statusRequest,
                widget: ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: controller.points.length,
                  itemBuilder: (context, index) {
                    ReceivingPointModel point = controller.points[index];
                    return Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      elevation: 4,
                      shadowColor: Colors.grey.shade300,
                      margin: const EdgeInsets.only(bottom: 14),
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // الاسم
                            Row(
                              children: [
                                const Icon(Icons.store,
                                    color: AppColor.primary, size: 22),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    point.name,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: AppColor.primary,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const Divider(height: 16, thickness: 0.8),

                            // العنوان
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Icon(Icons.location_on,
                                    color: Colors.orange, size: 20),
                                const SizedBox(width: 6),
                                Expanded(
                                  child: Text(
                                    point.address,
                                    style: const TextStyle(
                                        fontSize: 14, color: Colors.black87),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),

                            // وقت الفتح
                            Row(
                              children: [
                                const Icon(Icons.access_time,
                                    color: Colors.green, size: 20),
                                const SizedBox(width: 6),
                                Text(
                                  "وقت الافتتاح: ${point.openTime}",
                                  style: const TextStyle(
                                      fontSize: 14, color: Colors.black87),
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),

                            // وقت الإغلاق
                            Row(
                              children: [
                                const Icon(Icons.lock_clock,
                                    color: Colors.red, size: 20),
                                const SizedBox(width: 6),
                                Text(
                                  "وقت الإغلاق: ${point.closeTime}",
                                  style: const TextStyle(
                                      fontSize: 14, color: Colors.black87),
                                ),
                              ],
                            ),

                            const SizedBox(height: 10),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.edit,
                                      color: Colors.blue, size: 22),
                                  onPressed: () {
                                    _showReceivingPointDialog(
                                        context, controller,
                                        editPoint: point);
                                  },
                                ),
                                IconButton(
                                  icon: const Icon(Icons.delete,
                                      color: Colors.red, size: 22),
                                  onPressed: () {
                                    controller.deletePoint(point.id);
                                  },
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ));
          },
        ),
        floatingActionButton: FloatingActionButton(
          backgroundColor: AppColor.primary,
          onPressed: () {
            final controller = Get.find<ReceivingPointsController>();
            _showReceivingPointDialog(context, controller);
          },
          child: const Icon(Icons.add, color: Colors.white),
        ),
      ),
    );
  }

  void _showReceivingPointDialog(
      BuildContext context, ReceivingPointsController controller,
      {ReceivingPointModel? editPoint}) {
    final nameController = TextEditingController(text: editPoint?.name ?? '');
    final addressController =
        TextEditingController(text: editPoint?.address ?? '');
    final openTimeController =
        TextEditingController(text: editPoint?.openTime ?? '');
    final closeTimeController =
        TextEditingController(text: editPoint?.closeTime ?? '');

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(editPoint != null
              ? "تعديل نقطة الاستلام"
              : "إضافة نقطة استلام جديدة"),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          content: SingleChildScrollView(
            child: Column(
              children: [
                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(labelText: "اسم النقطة"),
                ),
                TextField(
                  controller: addressController,
                  decoration: const InputDecoration(labelText: "العنوان"),
                ),
                TextField(
                  controller: openTimeController,
                  decoration: const InputDecoration(labelText: "وقت الفتح"),
                ),
                TextField(
                  controller: closeTimeController,
                  decoration: const InputDecoration(labelText: "وقت الإغلاق"),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("إلغاء",
                  style: TextStyle(color: Colors.redAccent)),
            ),
            ElevatedButton(
              style:
                  ElevatedButton.styleFrom(backgroundColor: AppColor.primary),
              onPressed: () {
                final newPoint = {
                  "name": nameController.text,
                  "address": addressController.text,
                  "open_time": openTimeController.text,
                  "close_time": closeTimeController.text,
                };

                if (editPoint != null) {
                  controller.updatePoint(editPoint.id, newPoint);
                } else {
                  controller.addPoint(newPoint);
                }

                Navigator.pop(context);
              },
              child: const Text("حفظ",
                  style: TextStyle(color: Colors.white, fontSize: 16)),
            ),
          ],
        );
      },
    );
  }
}
