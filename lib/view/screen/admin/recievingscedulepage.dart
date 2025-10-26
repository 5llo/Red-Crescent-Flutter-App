import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:red_crescent/controller/admin/sceduleadmincontroller.dart';
import 'package:red_crescent/core/class/handlingdataview.dart';
import 'package:red_crescent/core/constant/color.dart';
import 'package:red_crescent/data/datasource/remote/admin/sceduledataadmin.dart';

class ReceivingAdminSchedulePage extends StatelessWidget {
  const ReceivingAdminSchedulePage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller =
        Get.put(ReceivingScheduleController(ReceivingScheduleData(Get.find())));

    return Scaffold(
      appBar: AppBar(title: const Text(" جداول الاستلام ")),
      body: GetBuilder<ReceivingScheduleController>(
        builder: (_) {
          return Handlingdataview(
            statusrequest: controller.statusRequest,
            widget: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: controller.schedules.length,
              itemBuilder: (context, index) {
                final schedule = controller.schedules[index];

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
                        // اسم الطالب
                        Row(
                          children: [
                            const Icon(Icons.person,
                                color: AppColor.primary, size: 22),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                schedule.userName,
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

                        // نقطة الاستلام
                        Row(
                          children: [
                            const Icon(Icons.store,
                                color: Colors.orange, size: 20),
                            const SizedBox(width: 6),
                            Expanded(
                              child: DropdownButton<int?>(
                                isExpanded: true,
                                value: schedule.pointId,
                                hint: const Text("اختر نقطة الاستلام"),
                                items: controller.points
                                    .map(
                                      (p) => DropdownMenuItem<int?>(
                                        value: p.id,
                                        child: Text(p.name),
                                      ),
                                    )
                                    .toList(),
                                onChanged: (val) {
                                  schedule.pointId = val;
                                  controller.update();
                                },
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),

                        // وقت الاستلام
                        Row(
                          children: [
                            const Icon(Icons.access_time,
                                color: Colors.green, size: 20),
                            const SizedBox(width: 6),
                            Expanded(
                              child: Text(
                                schedule.receivingTime ?? "لم يتم تحديد وقت",
                                style: const TextStyle(fontSize: 14),
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.edit, color: Colors.blue),
                              onPressed: () async {
                                final now = DateTime.now();
                                final pickedDate = await showDatePicker(
                                  context: context,
                                  initialDate: schedule.receivingTime != null
                                      ? DateTime.parse(schedule.receivingTime!)
                                      : now,
                                  firstDate: DateTime(now.year - 1),
                                  lastDate: DateTime(now.year + 1),
                                );

                                if (pickedDate != null) {
                                  final pickedTime = await showTimePicker(
                                    context: context,
                                    initialTime: schedule.receivingTime != null
                                        ? TimeOfDay(
                                            hour: DateTime.parse(
                                                    schedule.receivingTime!)
                                                .hour,
                                            minute: DateTime.parse(
                                                    schedule.receivingTime!)
                                                .minute,
                                          )
                                        : TimeOfDay.now(),
                                  );

                                  if (pickedTime != null) {
                                    final newDateTime = DateTime(
                                      pickedDate.year,
                                      pickedDate.month,
                                      pickedDate.day,
                                      pickedTime.hour,
                                      pickedTime.minute,
                                    ).toString().substring(0, 19);

                                    // خزن الوقت مؤقتًا في الموديل فقط
                                    schedule.receivingTime = newDateTime;
                                    controller.update();
                                  }
                                }
                              },
                            ),
                          ],
                        ),

                        const SizedBox(height: 10),

                        // زر الحفظ
                        Align(
                          alignment: Alignment.centerRight,
                          child: ElevatedButton(
                            onPressed: () {
                              if (schedule.pointId == null) {
                                Get.snackbar(
                                  "تنبيه",
                                  "يجب اختيار نقطة الاستلام أولاً",
                                  snackPosition: SnackPosition.BOTTOM,
                                  backgroundColor:
                                      Colors.red.withOpacity(0.7),
                                  colorText: Colors.white,
                                );
                                return;
                              }
                              if (schedule.receivingTime == null) {
                                Get.snackbar(
                                  "تنبيه",
                                  "يجب اختيار وقت الاستلام أولاً",
                                  snackPosition: SnackPosition.BOTTOM,
                                  backgroundColor:
                                      Colors.red.withOpacity(0.7),
                                  colorText: Colors.white,
                                );
                                return;
                              }

                              controller.updateSchedule(
                                schedule.userId,
                                schedule.pointId,
                                schedule.receivingTime,
                              );

                             
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor:Colors.blueAccent,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                            child: const Text("حفظ",style: TextStyle(color: Colors.white),),
                          ),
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
    );
  }
}
