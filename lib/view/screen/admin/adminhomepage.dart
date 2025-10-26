import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:red_crescent/core/constant/color.dart';
import 'package:red_crescent/core/constant/imageassets.dart';
import 'package:red_crescent/core/constant/routes.dart';
import 'package:red_crescent/view/screen/admin/ambulancepage.dart';
import 'package:red_crescent/view/screen/admin/categorypage.dart';
import 'package:red_crescent/view/screen/admin/doctorspage.dart';
import 'package:red_crescent/view/screen/admin/dontainpage.dart';
import 'package:red_crescent/view/screen/admin/mediaclpointpage.dart';
import 'package:red_crescent/view/screen/admin/recievingpoints.dart';
import 'package:red_crescent/view/screen/admin/recievingscedulepage.dart';
import 'package:red_crescent/view/screen/admin/volenteerpage.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Adminhomepage extends StatelessWidget {
  const Adminhomepage({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isWide = width >= 700;

    return Scaffold(
      backgroundColor: Colors.white,
      floatingActionButton: _QuickAddFab(),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _HeaderCard(),
              const SizedBox(height: 16),
              _SearchField(),
              const SizedBox(height: 20),

              // ========== الإحصائيات ==========
              Text("إحصائيات سريعة", style: _titleStyle),
              const SizedBox(height: 12),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: const [
                  _StatCard(title: "الأطباء", value: "8", icon: Icons.medical_services),
                  _StatCard(title: "المتطوعون", value: "25", icon: Icons.volunteer_activism),
                  _StatCard(title: "المستخدمين", value: "6", icon: Icons.bloodtype),
                  _StatCard(title: "تبرعات نقدية", value: "1.2 م ل.س", icon: Icons.payments),
                  _StatCard(title: "سيارات الإسعاف", value: "3", icon: Icons.local_hospital),
                  _StatCard(title: "نقاط الاستقبال", value: "22", icon: Icons.warehouse),
                ],
              ),
              const SizedBox(height: 24),

              // ========== أقسام الإدارة ==========
              Text("إدارة الأقسام", style: _titleStyle),
              const SizedBox(height: 12),
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: isWide ? 4 : 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: isWide ? 1.35 : 1.15,
                children: [
                  _ManageTile(
                    title: "النقاط الطبية",
                    icon: Icons.location_city,
                    onTap: (){
                      Get.to(()=>const MedicalPointsPage());
                    }, // غيّر الروت إذا لزم
                    onCreate: () {},
                    onViewAll: () {},
                  ),
                  _ManageTile(
                    title: "الأطباء",
                    icon: Icons.person_search,
                    onTap: () => Get.to(()=>const DoctorsAdminPage()),
                    onCreate: () {},
                    onViewAll: () {},
                  ),
                  _ManageTile(
                    title: "نقاط الاستلام",
                    icon: Icons.warehouse,
                    onTap: (){
                      Get.to(()=>const ReceivingAdminPointsPage());
                    },
                    onCreate: () {},
                    onViewAll: () {},
                  ),
                  _ManageTile(
                    title: "جداول الاستلام",
                    icon: Icons.calendar_today,
                    onTap: () {
                      Get.to(()=>const ReceivingAdminSchedulePage());
                    },
                    onCreate: () {},
                    onViewAll: () {},
                  ),
                  _ManageTile(
                    title: "الإسعاف",
                    icon: Icons.local_hospital,
                    onTap: () {
                      Get.to(()=>const AmbulanceAdminPage());
                    },
                    onCreate: () {},
                    onViewAll: () {},
                  ),
                  _ManageTile(
                    title: "التبرعات",
                    icon: Icons.favorite,
                    onTap: (){
                      Get.to(()=>const AdminDonationsPage());
                    },
                    onCreate: () {},
                    onViewAll: () {},
                  ),
                  _ManageTile(
                    title: "المتطوعون",
                    icon: Icons.volunteer_activism_outlined,
                    onTap: () {
                      Get.to(()=>const AdminVolunteersPage());
                    },
                    onCreate: () {},
                    onViewAll: () {},
                  ),
                  _ManageTile(
                    title: "المستخدمون",
                    icon: Icons.people,
                    onTap: () {
                      Get.to(()=>const AdminUsersPage());

                      
                    }, // صفحة الفئات إن وجدت
                    onCreate: () {},
                    onViewAll: () {},
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // ========== آخر العمليات ==========
              Text("آخر العمليات", style: _titleStyle),
              const SizedBox(height: 12),
              _RecentActionsList(actions: const [
                _ActionItem("إضافة طبيب جديد: د. رضا احمد", "قبل 5 دقائق", Icons.person_add_alt_1),
                _ActionItem("تحديث نقطة استقبال: مركز الحمراء", "قبل 22 دقيقة", Icons.edit_location_alt),
                _ActionItem("حذف موعد استقبال قديم", "قبل ساعة", Icons.event_busy),
                _ActionItem("قبول متطوع: مهران مستريحي", "قبل ساعتين", Icons.how_to_reg),
                _ActionItem(" تبرع نقدي 150,000 ل.س", "اليوم 10:12 ص", Icons.check_circle),
              ]),
              const SizedBox(height: 28),
            ],
          ),
        ),
      ),
    );
  }

  TextStyle get _titleStyle => const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.bold,
        color: Colors.black87,
      );
}

// ====================== Widgets ======================

class _HeaderCard extends StatelessWidget {
  const _HeaderCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.grey.shade300, blurRadius: 8, offset: const Offset(0, 3)),
        ],
      ),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 24,
            backgroundImage: AssetImage(AppImageassets.logo),
          ),
          const SizedBox(width: 10),
          const Expanded(
            child: Text(
              "لوحة التحكم - الهلال الأحمر",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: AppColor.primary),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(width: 8),
          _HeaderIconButton(
            icon: Icons.notifications,
            onTap: () {},
          ),
          const SizedBox(width: 6),
          _HeaderIconButton(
            icon: Icons.settings,
            onTap: () {},
          ),
          const SizedBox(width: 6),
          _HeaderIconButton(
            icon: Icons.logout,
           onTap: () => _confirmLogout(context),
           
          ),
        ],
      ),
    );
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
class _HeaderIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _HeaderIconButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.grey.shade100,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Icon(icon, color: AppColor.primary, size: 22),
        ),
      ),
    );
  }
}

class _SearchField extends StatelessWidget {
  const _SearchField();

  @override
  Widget build(BuildContext context) {
    return TextField(
      textInputAction: TextInputAction.search,
      decoration: InputDecoration(
        hintText: "ابحث داخل لوحة التحكم…",
        prefixIcon: const Icon(Icons.search, color: Colors.grey),
        filled: true,
        fillColor: Colors.grey.shade100,
        contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 12),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;

  const _StatCard({
    required this.title,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 170,
      constraints: const BoxConstraints(minHeight: 84),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8, offset: const Offset(0, 3))],
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColor.primary.withOpacity(0.08),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: AppColor.primary, size: 22),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 12, color: Colors.grey)),
                const SizedBox(height: 2),
                Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ManageTile extends StatelessWidget {
  final String title;
  final IconData icon;
  final VoidCallback onTap;
  final VoidCallback onCreate;
  final VoidCallback onViewAll;

  const _ManageTile({
    required this.title,
    required this.icon,
    required this.onTap,
    required this.onCreate,
    required this.onViewAll,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8, offset: const Offset(0, 3))],
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: Column(
            children: [
              const SizedBox(height: 4),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColor.primary.withOpacity(0.08),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, size: 26, color: AppColor.primary),
              ),
              const SizedBox(height: 6),
              Text(
                title,
                style: const TextStyle(fontWeight: FontWeight.w700),
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
              ),
              const SizedBox(height: 12),
              
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _SmallActionChip(
                    label: "التفاصيل",
                    icon: Icons.info,
                    onTap: onCreate,
                  ),
                 
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}

class _SmallActionChip extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback onTap;
  const _SmallActionChip({required this.label, required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        decoration: BoxDecoration(
          color: AppColor.primary.withOpacity(0.08),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            Icon(icon, size: 16, color: AppColor.primary),
            const SizedBox(width: 6),
            Text(label, style: const TextStyle(fontSize: 12, color: AppColor.primary, fontWeight: FontWeight.w600)),
          ],
        ),
      ),
    );
  }
}

class _RecentActionsList extends StatelessWidget {
  final List<_ActionItem> actions;
  const _RecentActionsList({required this.actions});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: actions.length,
      separatorBuilder: (_, __) => const SizedBox(height: 8),
      itemBuilder: (context, i) {
        final a = actions[i];
        return Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColor.primary.withOpacity(0.08),
                  shape: BoxShape.circle,
                ),
                child: Icon(a.icon, color: AppColor.primary, size: 20),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(a.title, style: const TextStyle(fontWeight: FontWeight.w600)),
              ),
              const SizedBox(width: 8),
              Text(a.time, style: const TextStyle(color: Colors.grey, fontSize: 12)),
            ],
          ),
        );
      },
    );
  }
}

class _ActionItem {
  final String title;
  final String time;
  final IconData icon;
  const _ActionItem(this.title, this.time, this.icon);
}

class _QuickAddFab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return FloatingActionButton.extended(
      backgroundColor: AppColor.primary,
      foregroundColor: Colors.white,
      icon: const Icon(Icons.add),
      label: const Text("إضافة سريعة"),
      onPressed: () {
        // افتح BottomSheet بسيط للاختصار
        showModalBottomSheet(
          context: context,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
          ),
          builder: (_) => Padding(
            padding: const EdgeInsets.all(16),
            child: Wrap(
              runSpacing: 10,
              children: [
                _QuickAddItem("إضافة طبيب", Icons.person_add_alt_1, () {}),
                _QuickAddItem("إضافة نقطة استقبال", Icons.add_location_alt, () {}),
                _QuickAddItem("إضافة جدول استقبال", Icons.event_available, () {}),
                _QuickAddItem("تسجيل تبرع", Icons.favorite, () {}),
                _QuickAddItem("قبول متطوع", Icons.how_to_reg, () {}),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _QuickAddItem extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback onTap;
  const _QuickAddItem(this.label, this.icon, this.onTap);

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: AppColor.primary),
      title: Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
      onTap: () {
        Navigator.pop(context);
        onTap();
      },
    );
  }
}
