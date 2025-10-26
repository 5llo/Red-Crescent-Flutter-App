import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:red_crescent/controller/user/donation_controller.dart';
import 'package:red_crescent/core/class/handlingdataview.dart';
import 'package:red_crescent/core/constant/color.dart';
import 'package:red_crescent/core/constant/imageassets.dart';
import 'package:red_crescent/data/model/user/donation_model.dart';

class DonationsPage extends StatelessWidget {
  const DonationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(DonationController());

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
          builder: (controller) {
            return Handlingdataview(
              statusrequest: controller.statusRequest,
              widget: Column(
                children: [
                  Expanded(
                    child: ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: controller.donations.length,
                      itemBuilder: (context, index) {
                        final donation = controller.donations[index];
                        return _donationCard(context, donation, controller);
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
                        "إضافة تبرع جديد",
                        style: TextStyle(fontSize: 16, color: Colors.white),
                      ),
                      onPressed: () => _showDonationDialog(context, controller),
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

  Widget _donationCard(BuildContext context, DonationModel donation, DonationController controller) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 3,
      margin: const EdgeInsets.only(bottom: 16),
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        leading: Icon(
          donation.type == 'blood' ? Icons.bloodtype : Icons.attach_money,
          color: AppColor.primary,
          size: 32,
        ),
        title: Text(
          donation.type == 'blood' ? "تبرع دم" : "تبرع نقدي",
          style: const TextStyle(fontWeight: FontWeight.bold, color: AppColor.primary),
        ),
        subtitle: donation.type == 'blood'
            ? Text(
                "الكمية: ${_formatAmount(donation.amount)} غرام\n"
                "زمرة الدم: ${donation.bloodType}\n"
                "العنوان: ${donation.depositAddress}\n"
                "التاريخ: ${donation.donationDate}")
            : Text(
                "المبلغ: ${_formatAmount(donation.amount)} ل.س\n"
                "طريقة الدفع: ${donation.paymentMethod}"
                "${donation.paymentMethod == 'crypto' ? ' (${donation.cryptoCurrency})' : ''}\n"
                "التاريخ: ${donation.donationDate}"),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: const Icon(Icons.edit, color: AppColor.primary),
              onPressed: () => _showDonationDialog(context, controller, donation: donation),
            ),
            IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              onPressed: () => _confirmDelete(context, controller, donation),
            ),
          ],
        ),
      ),
    );
  }

void _showDonationDialog(BuildContext context, DonationController controller,
    {DonationModel? donation}) {
  final amountController = TextEditingController(
  text: donation != null 
      ? _formatAmount(donation.amount)  // استخدم نفس دالة _formatAmount
      : '',
);

  final addressController =
      TextEditingController(text: donation?.depositAddress ?? '');
  final bloodTypeController =
      TextEditingController(text: donation?.bloodType ?? 'A+');
  final dateController =
      TextEditingController(text: donation?.donationDate ?? '');

  String currentType = donation?.type ?? 'blood';
  String currentPaymentMethod = donation?.paymentMethod ?? 'sham_cash';

  // 👇 متغير للعملة الرقمية بدل الـ TextEditingController
  String selectedCrypto = (donation?.cryptoCurrency ?? 'USDT').toUpperCase();

  const walletAddress = "0x1234567890ABCDEF"; // 👈 ثابت

  showDialog(
    context: context,
    barrierDismissible: false, // لمنع الإغلاق بالضغط خارج الديالوج
    builder: (context) {
      return StatefulBuilder(builder: (context, setStateDialog) {
        return AlertDialog(
          title: Text(donation != null ? "تعديل التبرع" : "إضافة تبرع جديد"),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          content: SingleChildScrollView(
            child: Column(
              children: [
                // نوع التبرع
                DropdownButtonFormField<String>(
                  value: currentType,
                  decoration: const InputDecoration(labelText: "نوع التبرع"),
                  items: const [
                    DropdownMenuItem(value: 'blood', child: Text("دم")),
                    DropdownMenuItem(value: 'cash', child: Text("مادي")),
                  ],
                  onChanged: (val) => setStateDialog(() => currentType = val!),
                ),
                const SizedBox(height: 12),

                /// ====== تبرع دم ======
                if (currentType == 'blood') ...[
                  TextField(
                    controller: amountController,
                    keyboardType: TextInputType.number,
                    decoration:
                        const InputDecoration(labelText: "الكمية (بالغرام)"),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: addressController,
                    decoration: const InputDecoration(labelText: "العنوان"),
                  ),
                  const SizedBox(height: 8),
                  DropdownButtonFormField<String>(
                    value: bloodTypeController.text,
                    decoration: const InputDecoration(labelText: "زمرة الدم"),
                    items: const [
                      DropdownMenuItem(value: 'A+', child: Text('A+')),
                      DropdownMenuItem(value: 'A-', child: Text('A-')),
                      DropdownMenuItem(value: 'B+', child: Text('B+')),
                      DropdownMenuItem(value: 'B-', child: Text('B-')),
                      DropdownMenuItem(value: 'O+', child: Text('O+')),
                      DropdownMenuItem(value: 'O-', child: Text('O-')),
                      DropdownMenuItem(value: 'AB+', child: Text('AB+')),
                      DropdownMenuItem(value: 'AB-', child: Text('AB-')),
                    ],
                    onChanged: (val) =>
                        setStateDialog(() => bloodTypeController.text = val!),
                  ),
                ],

                /// ====== تبرع نقدي ======
                if (currentType == 'cash') ...[
                  TextField(
                    controller: amountController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: currentPaymentMethod == 'crypto'
                          ? "المبلغ (USDT)"
                          : "المبلغ (ل.س)",
                    ),
                  ),
                  const SizedBox(height: 8),
                  DropdownButtonFormField<String>(
                    value: currentPaymentMethod,
                    decoration:
                        const InputDecoration(labelText: "طريقة الدفع"),
                    items: const [
                      DropdownMenuItem(
                          value: 'sham_cash', child: Text('شام كاش')),
                      DropdownMenuItem(
                          value: 'bemo_bank', child: Text('بنك بيمو')),
                      DropdownMenuItem(
                          value: 'crypto', child: Text('عملات رقمية')),
                    ],
                    onChanged: (val) =>
                        setStateDialog(() => currentPaymentMethod = val!),
                  ),

                  /// ====== إذا الدفع crypto ======
                  if (currentPaymentMethod == 'crypto') ...[
                    const SizedBox(height: 8),
                    DropdownButtonFormField<String>(
                      value: selectedCrypto,
                      decoration:
                          const InputDecoration(labelText: "نوع العملة"),
                      items: const [
                        DropdownMenuItem(value: 'USDT', child: Text('USDT')),
                        DropdownMenuItem(value: 'BTC', child: Text('BTC')),
                      ],
                      onChanged: (val) =>
                          setStateDialog(() => selectedCrypto = val!),
                    ),
                    const SizedBox(height: 8),
                    // عنوان المحفظة + زر نسخ
                    Row(
                      children: [
                        Expanded(
                          child: SelectableText(
                            "Wallet: $walletAddress",
                            style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.black87),
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.copy, color: AppColor.primary),
                          onPressed: () {
                            Clipboard.setData(
                                const ClipboardData(text: walletAddress));
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                  content: Text("تم نسخ عنوان المحفظة"),
                                  behavior: SnackBarBehavior.floating),
                            );
                          },
                        ),
                      ],
                    ),
                  ],
                ],

                const SizedBox(height: 8),
                // التاريخ
                TextField(
                  controller: dateController,
                  decoration: const InputDecoration(labelText: "التاريخ"),
                  readOnly: true,
                  onTap: () async {
                    FocusScope.of(context).requestFocus(FocusNode());
                    DateTime? picked = await showDatePicker(
                      context: context,
                      initialDate: DateTime.now(),
                      firstDate: DateTime(2020),
                      lastDate: DateTime(2030),
                    );
                    if (picked != null) {
                      setStateDialog(() {
                        dateController.text =
                            "${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}";
                      });
                    }
                  },
                ),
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
                // 👇 اغلاق الديالوج أولاً
                Navigator.pop(context);

                DonationModel newDonation = DonationModel(
                  id: donation?.id,
                  type: currentType,
                  amount: amountController.text,
                  donationDate: dateController.text,
                  depositAddress: addressController.text,
                  bloodType: bloodTypeController.text,
                  paymentMethod: currentPaymentMethod,
                  cryptoCurrency:
                      currentPaymentMethod == 'crypto' ? selectedCrypto : null,
                );

             

                bool success =
                    await controller.createOrUpdateDonation(newDonation);

       
           

                // 👇 إظهار Snackbar
                Get.snackbar(
                  success ? "تم بنجاح" : "خطأ",
                  success
                      ? "تم حفظ التبرع بنجاح"
                      : "فشل حفظ التبرع",
                  snackPosition: SnackPosition.BOTTOM,
                  backgroundColor: success
                      ? Colors.green.shade300
                      : Colors.red.shade300,
                  colorText: Colors.white,
                  margin: const EdgeInsets.all(12),
                );
              },
              child: const Text("حفظ", style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      });
    },
  );
}

  void _confirmDelete(BuildContext context, DonationController controller, DonationModel donation) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("تأكيد الحذف"),
        content: const Text("هل أنت متأكد من حذف هذا التبرع؟"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("إلغاء", style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () async {
              Navigator.pop(context);
             
              bool success = await controller.deleteDonation(donation.id!);

          

              if (success) {
                Get.snackbar(
                  "تم الحذف",
                  "تم حذف التبرع بنجاح",
                  snackPosition: SnackPosition.BOTTOM,
                  backgroundColor: Colors.green.shade300,
                  colorText: Colors.white,
                );
              } else {
                Get.snackbar(
                  "خطأ",
                  "فشل حذف التبرع",
                  snackPosition: SnackPosition.BOTTOM,
                  backgroundColor: Colors.red.shade300,
                  colorText: Colors.white,
                );
              }
            },
            child: const Text("حذف", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}

String _formatAmount(dynamic amount) {
  double value = double.tryParse(amount.toString()) ?? 0;
  if (value % 1 == 0) return value.toInt().toString();
  return value.toString();
}
