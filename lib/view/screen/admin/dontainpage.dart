import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:red_crescent/controller/admin/admindonationcontroller.dart';
import 'package:red_crescent/core/class/handlingdataview.dart';
import 'package:red_crescent/core/constant/color.dart';
import 'package:red_crescent/data/model/admin/donationmodel.dart';

class AdminDonationsPage extends StatelessWidget {
  const AdminDonationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(DonationController());

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: AppColor.primary,
          title: const Text(
            "التبرعات",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
        ),
        body: GetBuilder<DonationController>(
          builder: (_) {
            return Handlingdataview(
              statusrequest: controller.statusRequest,
              widget: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: controller.donations.length,
                itemBuilder: (context, index) {
                  final donation = controller.donations[index];
                  final user = donation.user;

                  String amountDisplay = donation.type == 'blood'
    ? "${double.parse(donation.amount).toString()} غرام"
    : donation.paymentMethod == 'crypto'
        ? "${double.parse(donation.amount).toString()} ${donation.cryptoCurrency ?? ''}"
        : "${double.parse(donation.amount).toString()} ل.س";


                  return Card(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    elevation: 3,
                    margin: const EdgeInsets.only(bottom: 12),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Icon(Icons.person, color: AppColor.primary, size: 20),
                              const SizedBox(width: 6),
                              Expanded(
                                child: Text(user['full_name'] ?? '', style: const TextStyle(fontWeight: FontWeight.bold)),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                            decoration: BoxDecoration(
                              color: donation.type == 'cash' ? Colors.green[100] : Colors.red[100],
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  donation.type == 'cash' ? Icons.attach_money : Icons.bloodtype,
                                  color: donation.type == 'cash' ? Colors.green : Colors.red,
                                  size: 18,
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  donation.type == 'cash' ? 'تبرع مادي' : 'تبرع دم',
                                  style: TextStyle(
                                    color: donation.type == 'cash' ? Colors.green[800] : Colors.red[800],
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 6),
                          Row(
                            children: [
                              const Icon(Icons.monetization_on, color: Colors.orange, size: 18),
                              const SizedBox(width: 6),
                              Expanded(child: Text(donation.type == 'cash'
                                  ? "المبلغ: $amountDisplay"
                                  : "فصيلة الدم: ${donation.bloodType ?? ''} - الكمية: ${donation.amount} غرام")),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Row(
                            children: [
                              const Icon(Icons.calendar_today, color: Colors.blueGrey, size: 18),
                              const SizedBox(width: 6),
                              Text("التاريخ: ${donation.donationDate}"),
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
}
