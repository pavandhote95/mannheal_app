import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:mannheal/modules/profile/views/edit_profile_view.dart';
import '../../../constants/AppTextStyle.dart';
import '../../../constants/Colors.dart';

import '../../MedicineOrders/views/medicine_orders_view.dart';
import '../../order_history/views/order_history_view.dart';
import '../../privacy_policy/views/privacy_policy_view.dart';
import '../../profilequipmentorder/views/profilequipmentorder_view.dart';
import '../controllers/profile_controller.dart';
import '../../profillabtests/views/profillabtests_view.dart';

class ProfileView extends StatelessWidget {
  // Access the existing ProfileController
  final ProfileController controller = Get.put(ProfileController());

  ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: AppColors.white,
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 24),
        child: Column(
          children: [
            // PROFILE HEADER
            Obx(() => _buildProfileHeader(controller)),

            // HEALTH SERVICES TITLE
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 26, 20, 12),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "My Health Services",
                  style: AppTextStyle.semiBold(
                      fontSize: 18, color: AppColors.black),
                ),
              ),
            ),

            // GRID OF SERVICES
            _healthServiceGrid(width),
          ],
        ),
      ),
    );
  }

  // ------------------ PROFILE HEADER ------------------
  Widget _buildProfileHeader(ProfileController controller) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(10, 40, 10, 30),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.blurDark, AppColors.softBackground],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 5,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("My Profile",
                style: AppTextStyle.Bold(color: Colors.white, fontSize: 20)),
            const SizedBox(height: 25),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  alignment: Alignment.bottomRight,
                  children: [
                    CircleAvatar(
                      radius: 40,
                      backgroundColor: Colors.grey.shade300,
                      child: ClipOval(
                        child: controller.profileImage.value != ""
                            ? Image.network(
                                controller.profileImage.value,
                                width: 70,
                                height: 70,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) =>
                                    Icon(FontAwesomeIcons.user, size: 52),
                              )
                            : Icon(FontAwesomeIcons.user, size: 52),
                      ),
                    ),
                    InkWell(
                      onTap: () async {
                        // Navigate to EditProfileView
                        await Get.to(() => EditProfileView());
                        // Refresh profile after returning
                        await controller.fetchProfile();
                      },
                      child: CircleAvatar(
                        radius: 12,
                        backgroundColor: AppColors.primaryColor,
                        child:
                            Icon(Icons.edit, size: 16, color: Colors.white),
                      ),
                    )
                  ],
                ),
                const SizedBox(width: 16),
                Flexible(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(controller.name.value,
                          style: AppTextStyle.Bold(fontSize: 18)),
                      const SizedBox(height: 6),
                      Text(controller.email.value,
                          style: AppTextStyle.regular(
                              fontSize: 13, color: AppColors.textHintColor)),
                      Text(controller.mobile.value,
                          style: AppTextStyle.regular(
                              fontSize: 13, color: AppColors.textHintColor)),
                      const SizedBox(height: 10),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(Icons.location_on, color: Colors.black, size: 22),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(controller.address.value,
                                style: AppTextStyle.regular(
                                    fontSize: 13, color: Colors.black)),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ------------------ HEALTH SERVICE GRID ------------------
  Widget _healthServiceGrid(double screenWidth) {
    final List<_HealthServiceItem> services = [
      _HealthServiceItem(
          "Medicine Orders",
          Icons.medical_services,
          AppColors.themedark,
          () => Get.to(() => MedicineOrdersPage())),
      _HealthServiceItem(
          "Lab Tests", Icons.science, AppColors.labtheme, () => Get.to(() => LabTestsPage())),
      _HealthServiceItem(
          "Order History",
          Icons.history,
          AppColors.blurDark,
          () => Get.to(() => OrderHistoryView())),
      _HealthServiceItem(
          "Rent Equipment Order",
          Icons.medical_services_outlined,
          AppColors.Equipmenttheme,
          () => Get.to(() => MedicalEquipmentOrdersPage())),
      _HealthServiceItem(
          "Buy Equipment Order",
          Icons.shopping_bag,
          AppColors.Equipmenttheme,
          () => Get.to(() => MedicalEquipmentOrdersPage())),
      _HealthServiceItem(
          "Privacy Policy",
          Icons.privacy_tip,
          AppColors.black,
          () => Get.to(() => PrivacyPolicyView())),
      _HealthServiceItem(
          "Terms & Conditions",
          Icons.description,
          AppColors.black,
          () => Get.to(() => PrivacyPolicyView())),
      _HealthServiceItem("Support", Icons.support_agent, AppColors.greenDark, () {}),
      _HealthServiceItem("Contact Us", Icons.call, AppColors.greenDark, () {}),
      _HealthServiceItem(
        "Logout",
        Icons.logout,
        AppColors.labtheme.withOpacity(0.85),
        () {
          Get.defaultDialog(
            title: "Logout",
            middleText: "Are you sure you want to logout?",
            titleStyle:
                AppTextStyle.semiBold(fontSize: 18, color: AppColors.black),
            middleTextStyle:
                AppTextStyle.Medium(fontSize: 15, color: AppColors.black),
            confirm: ElevatedButton(
              onPressed: () {
                Get.back();
                controller.logout();
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              child: Text("Yes",
                  style: AppTextStyle.Medium(
                      fontSize: 15, color: AppColors.white)),
            ),
            cancel: ElevatedButton(
              onPressed: () => Get.back(),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.grey),
              child: Text("No",
                  style: AppTextStyle.Medium(
                      fontSize: 15, color: AppColors.black)),
            ),
          );
        },
      ),
    ];

    int crossAxisCount = screenWidth > 600 ? 3 : 2;

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 20),
      itemCount: services.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 1,
      ),
      itemBuilder: (context, index) => _serviceTile(services[index]),
    );
  }

  Widget _serviceTile(_HealthServiceItem item) {
    return GestureDetector(
      onTap: item.onTap,
      child: Container(
        decoration: BoxDecoration(
          color: item.color.withOpacity(0.95),
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: item.color.withOpacity(0.25),
              blurRadius: 10,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 22,
              backgroundColor: Colors.white.withOpacity(0.2),
              child: Icon(item.icon, color: Colors.white, size: 26),
            ),
            const SizedBox(height: 12),
            Text(
              item.title,
              style: AppTextStyle.semiBold(fontSize: 14, color: Colors.white),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}

// ------------------ HEALTH SERVICE ITEM MODEL ------------------
class _HealthServiceItem {
  final String title;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  _HealthServiceItem(this.title, this.icon, this.color, this.onTap);
}
