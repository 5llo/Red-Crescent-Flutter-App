import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:red_crescent/core/constant/color.dart';
import 'package:red_crescent/data/model/admin/reversationomodel.dart';

class ReservationCard extends StatelessWidget {
  final ReservationModel res;

  const ReservationCard({super.key, required this.res});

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
            _rowIconText(Icons.person, 'الاسم الأصلي: ${res.customerName}'),
            _rowIconText(Icons.badge, 'اسم صاحب الحجز: ${res.madeBy}'),
            _rowIconText(Icons.people, 'عدد الأشخاص: ${res.numberOfPersons}'),
            _rowIconText(Icons.attach_money, 'الضريبة: ${res.tax.toStringAsFixed(0)} ل.س'),
            _rowIconText(Icons.date_range, 'بداية: ${_formatDate(res.startDate)}'),
            _rowIconText(Icons.date_range, 'نهاية: ${_formatDate(res.endDate)}'),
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
          Expanded(child: Text(text, style: const TextStyle(fontSize: 15))),
        ],
      ),
    );
  }
}
