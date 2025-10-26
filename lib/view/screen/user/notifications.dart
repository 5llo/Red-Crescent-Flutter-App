import 'package:flutter/material.dart';

class NotificationsPage extends StatelessWidget {
  final List<Map<String, String>> notifications = [
    {
      "title": "حملة تبرع بالدم",
      "body": "يوجد حملة تبرع بالدم غداً في المستشفى المركزي.",
      "time": "منذ 10 دقائق"
    },
    {
      "title": "جدول جديد",
      "body": "تم تحديث جدول استقبال المتبرعين في نقطة الحي الشمالي.",
      "time": "منذ ساعة"
    },
    {
      "title": "تطوع جديد",
      "body": "تمت إضافة فرصة جديدة للتطوع في حملة رمضان.",
      "time": "منذ يوم"
    },
    {
      "title": "إشعار مهم",
      "body": "يرجى التحقق من بياناتك الشخصية وتحديثها.",
      "time": "منذ 3 أيام"
    },
  ];

  NotificationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text(
          "الإشعارات",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: notifications.length,
        itemBuilder: (context, index) {
          final notification = notifications[index];
          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(14),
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
              children: [
                // أيقونة
                CircleAvatar(
                  radius: 24,
                  backgroundColor: Colors.redAccent.withOpacity(0.1),
                  child: const Icon(Icons.notifications,
                      color: Colors.redAccent, size: 26),
                ),
                const SizedBox(width: 12),

                // محتوى الإشعار
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        notification["title"]!,
                        style: const TextStyle(
                            fontSize: 15, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        notification["body"]!,
                        style: const TextStyle(
                            fontSize: 13, color: Colors.black87),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        notification["time"]!,
                        style:
                            const TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
