import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:get/get.dart';
import 'package:red_crescent/core/constant/color.dart';
import 'package:red_crescent/core/constant/imageassets.dart';
import 'package:red_crescent/core/constant/routes.dart';
import 'package:red_crescent/core/services/services.dart';
import 'package:red_crescent/view/screen/user/donationpage.dart';
import 'package:red_crescent/view/screen/user/medicalpoint.dart';
import 'package:red_crescent/view/screen/user/notifications.dart';
import 'package:red_crescent/view/screen/user/profilepage.dart';
import 'package:red_crescent/view/screen/user/recievingpoints.dart';
import 'package:red_crescent/view/screen/user/recievingschedulepage.dart';
import 'package:red_crescent/view/screen/user/volunteerpage.dart';

class UserHomePage extends StatelessWidget {
  const UserHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    MyServices myServices = Get.find();
    String ?name =myServices.sharedPreferences.getString("name");
    print(name);
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.shade300,
                      blurRadius: 8,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Section: Logo + Greeting
                    Row(
                      children: [
                        const CircleAvatar(
                          radius: 25,
                          backgroundImage: AssetImage(AppImageassets.logo),
                        ),
                        const SizedBox(width: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "مرحباً,",
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.grey,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                            name ?? "user",
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: AppColor.primary,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    // Section: Icons
                    Row(
                      children: [
                        // Notification Icon with badge
                        Stack(
                          children: [
                            IconButton(
                              icon: const Icon(Icons.notifications,
                                  color: AppColor.primary, size: 28),
                              onPressed: () {
                                Get.to(NotificationsPage());
                              },
                            ),
                            // Optional: Red dot for new notifications
                            Positioned(
                              right: 6,
                              top: 6,
                              child: Container(
                                width: 10,
                                height: 10,
                                decoration: BoxDecoration(
                                  color: Colors.red,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                      color: Colors.white, width: 1.5),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(width: 8),
                        // Profile Icon
                        CircleAvatar(
                          radius: 20,
                          backgroundColor: Colors.grey.shade200,
                          child:  IconButton(
                              onPressed: () {
                                Get.to( const ProfilePage());
                              },
                              icon: const Icon(
                                Icons.person,
                                color: Colors.grey,
                                size: 24,
                              )),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // ===== Search Bar =====
              TextField(
                decoration: InputDecoration(
                  hintText: "ابحث عن طبيب، خدمة أو نقطة طبية...",
                  prefixIcon: const Icon(Icons.search, color: Colors.grey),
                  suffixIcon:
                      const Icon(Icons.filter_list, color: AppColor.primary),
                  filled: true,
                  fillColor: Colors.grey.shade100,
                  contentPadding:
                      const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 25),

              // ===== Red Crescent Banner =====
              ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: Stack(
                  children: [
                    Image.asset(
                      AppImageassets
                          .redCrescentBanner, // ضع صورة الهلال الأحمر هنا
                      width: double.infinity,
                      height: 200,
                      fit: BoxFit.cover,
                    ),
                    Container(
                      width: double.infinity,
                      height: 200,
                      color: Colors.black.withOpacity(0.25),
                      alignment: Alignment.bottomCenter,
                      child: Container(
                        height: 30,
                        color: Colors.black.withOpacity(0.5),
                        width: double.infinity,
                        child: const Text(
                          "الهلال الأحمر - نحن هنا لمساعدتك",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),

              // ===== Quick Actions =====
              const Text(
                "الخدمات :",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 3,
                mainAxisSpacing: 4,
                crossAxisSpacing: 4,
                childAspectRatio: 1,
                children: [
                  _quickAction(Icons.local_hospital, "النقاط الطبية", () {
                    Get.toNamed(AppRoute.medicalpoint);
                  }),
                  _quickAction(Icons.person_search, "الأطباء", () {
                    Get.toNamed(AppRoute.doctorspage);
                  }),
                  _quickAction(Icons.calendar_today, "الجدول", () {
                    Get.to(const ReceivingSchedulePage());
                  }),
                  _quickAction(Icons.warehouse, "مراكز التسليم ", () {
                    Get.to(const ReceivingPointsPage());
                  }),
                  _quickAction(Icons.favorite, "تبرع", () {
                    Get.to(const DonationsPage());
                  }),
                  _quickAction(Icons.group, "تطوع", () {
                    Get.to(const VolunteerPage());
                  }),
                ],
              ),
              const SizedBox(height: 30),

              // ===== Latest News =====
              const Text(
                "آخر الأخبار :",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              CarouselSlider(
                options: CarouselOptions(
                  height: 170,
                  autoPlay: true,
                  enlargeCenterPage: true,
                  viewportFraction: 0.85,
                ),
                items: [
                  _newsCard("حملة تبرع بالدم", AppImageassets.two),
                  _newsCard("التطوع في رمضان", AppImageassets.three),
                  _newsCard("إسعافات أولية", AppImageassets.one),
                ],
              ),
              const SizedBox(height: 30),

              // ===== Nearby Services / New Section =====
              const Text(
                "جانب من مراكزنا :",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              SizedBox(
                height: 150,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    _serviceCard("مشفى الهلال", AppImageassets.five),
                    _serviceCard("احدث الاجهزة", AppImageassets.six),
                    _serviceCard("عناية فائقة", AppImageassets.seven),
                    _serviceCard("امهر الاطباء", AppImageassets.eight),
                  ],
                ),
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

// ===== Quick Action Widget =====
  Widget _quickAction(IconData icon, String label, VoidCallback onTap) {
    return InkWell(
      onTap: onTap, // هنا تضيف الانتقال
      borderRadius: BorderRadius.circular(14), // شكل مستدير عند الضغط
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: AppColor.primary, size: 32),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }

  // ===== News Card Widget =====
  Widget _newsCard(String title, String imgPath) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(imgPath, fit: BoxFit.cover),
          Container(
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.35),
              borderRadius: BorderRadius.circular(14),
            ),
            alignment: Alignment.center,
            child: Text(
              title,
              style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }

  // ===== Nearby Service Card =====
  Widget _serviceCard(String title, String imgPath) {
    return Container(
      width: 140,
      margin: const EdgeInsets.only(right: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        image: DecorationImage(
          image: AssetImage(imgPath),
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        alignment: Alignment.bottomCenter,
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          gradient: LinearGradient(
            begin: Alignment.bottomCenter,
            end: Alignment.topCenter,
            colors: [Colors.black.withOpacity(0.6), Colors.transparent],
          ),
        ),
        child: Text(
          title,
          style: const TextStyle(
              color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
