import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:red_crescent/core/constant/color.dart';
import 'package:red_crescent/data/model/admin/mealorder.dart';

class MealOrderCard extends StatelessWidget {
  final MealOrderModel order;

  const MealOrderCard({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _rowIconText(Icons.person, 'الاسم: ${order.requesterName}'),
            _rowIconText(Icons.meeting_room, 'رقم الغرفة: ${order.roomNumber}'),
            _rowIconText(Icons.receipt_long, 'رقم الطلب: ${order.orderNumber}'),
            _rowIconText(Icons.people, 'عدد الأشخاص: ${order.numberOfPersons}'),
            _rowIconText(Icons.attach_money, 'المبلغ المدفوع: ${order.amountPaid.toStringAsFixed(0)} ل.س'),
            _rowIconText(Icons.calendar_today, 'تاريخ الطلب: ${_formatDate(order.orderDate)}'),
          ],
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    return DateFormat('yyyy-MM-dd – hh:mm a').format(date);
  }

  Widget _rowIconText(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(icon, color: AppColor.primary, size: 20),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 15),
            ),
          ),
        ],
      ),
    );
  }
}
