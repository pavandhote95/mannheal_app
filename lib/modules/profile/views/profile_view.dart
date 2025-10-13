import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:mannheal/modules/profile/views/edit_profile_view.dart';
import 'package:mannheal/modules/profillabtests/views/profillabtests_view.dart';
import '../../../constants/AppTextStyle.dart';
import '../../../constants/Colors.dart';
import '../../MedicineOrders/views/medicine_orders_view.dart';
import '../../order_history/views/order_history_view.dart';
import '../../privacy_policy/views/privacy_policy_view.dart';
import '../../profilequipmentorder/views/profilequipmentorder_view.dart';
import '../controllers/profile_controller.dart';

class ProfileView extends GetView<ProfileController> {
  @override
  final ProfileController controller = Get.put(ProfileController());

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final width = media.size.width;
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Obx(() => SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: 24),
            child: Column(
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.fromLTRB(10, 40, 10, 30),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        AppColors.blurDark,
                        AppColors.softBackground,
                      ],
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
                        Text(
                          "My Profile",
                          style: AppTextStyle.Bold(
                              color: Colors.white, fontSize: 20),
                        ),
                        const SizedBox(height: 25),
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Stack(
                                alignment: Alignment.bottomRight,
                                children: [
                                  CircleAvatar(
                                    radius: 40,
                                    backgroundColor: Colors.grey.shade300,
                                    child: ClipOval(
                                      child: Image.network(
                                        controller.profileImage.value,
                                        fit: BoxFit.cover,
                                        width: 70,
                                        height: 70,
                                        errorBuilder:
                                            (context, error, stackTrace) {
                                          return Icon(
                                            FontAwesomeIcons.user,
                                            size: 52,
                                            color: Colors.grey,
                                          );
                                        },
                                      ),
                                    ),
                                  ),
                                  InkWell(
                                    onTap: () {
                                      Get.to(() => EditProfileView());
                                    },
                                    child: CircleAvatar(
                                      radius: 12,
                                      backgroundColor: AppColors.primaryColor,
                                      child: Icon(Icons.edit,
                                          color: Colors.white, size: 16),
                                    ),
                                  )
                                ],
                              ),
                              const SizedBox(width: 16),
                              Flexible(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      controller.name.value,
                                      style: AppTextStyle.Bold(fontSize: 18),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      controller.email.value,
                                      style: AppTextStyle.regular(
                                          fontSize: 13,
                                          color: AppColors.textHintColor),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    Text(
                                      controller.mobile.value,
                                      style: AppTextStyle.regular(
                                          fontSize: 13,
                                          color: AppColors.textHintColor),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    const SizedBox(height: 10),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 20),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(Icons.location_on,
                                color: Colors.black, size: 22),
                            const SizedBox(width: 12),
                            Flexible(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Address",
                                    style: AppTextStyle.Bold(
                                        fontSize: 16, color: Colors.black),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    controller.address.value,
                                    style: AppTextStyle.regular(
                                        fontSize: 13, color: Colors.black),
                                    maxLines: 3,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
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
                _healthServiceGrid(width),
              ],
            ),
          )),
    );
  }

  Widget _healthServiceGrid(double screenWidth) {
    final List<_HealthServiceItem> services = [
      _HealthServiceItem("Medicine Orders", Icons.medical_services,
          AppColors.themedark, () => Get.to(() => MedicineOrdersPage())),
      _HealthServiceItem("Lab Tests", Icons.science, AppColors.labtheme,
          () => Get.to(() => LabTestsPage())),
      _HealthServiceItem("Order History", Icons.history, AppColors.blurDark,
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
      _HealthServiceItem("Privacy Policy", Icons.privacy_tip, AppColors.black,
          () => Get.to(() => PrivacyPolicyView())),
      _HealthServiceItem("Terms & Conditions", Icons.description,
          AppColors.black, () => Get.to(() => PrivacyPolicyView())),

      // ☎️ Support & Contact
      _HealthServiceItem("Support", Icons.support_agent, AppColors.greenDark,
          () {
        // Navigate to support page
      }),
      _HealthServiceItem("Contact Us", Icons.call, AppColors.greenDark, () {
        // Navigate to contact page
      }),
   _HealthServiceItem(
  "Logout",
  Icons.logout,
  AppColors.labtheme.withOpacity(0.85),
  () {
    Get.defaultDialog(
      title: "Logout",
      middleText: "Are you sure you want to logout?",
      titleStyle: AppTextStyle.semiBold(
          fontSize: 18, color: AppColors.black),
      middleTextStyle: AppTextStyle.Medium(
          fontSize: 15, color: AppColors.black),
      backgroundColor: AppColors.Equipmenttheme,
      radius: 20,
      confirm: SizedBox(
        width: 100,
        child: ElevatedButton(
          onPressed: () {
            Get.back(); // Close dialog
            controller.logout(); // Call logout API
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.red, // Red button
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          child: Text(
            "Yes",
            style: AppTextStyle.Medium(
                fontSize: 15, color: Colors.white),
          ),
        ),
      ),
      cancel: SizedBox(
        width: 100,
        child: ElevatedButton(
          onPressed: () => Get.back(),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.grey,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          child: Text(
            "No",
            style: AppTextStyle.Medium(
                fontSize: 15, color: AppColors.black),
          ),
        ),
      ),
    );
  },
),

  
    ];

    int crossAxisCount = 2;
    if (screenWidth > 600) {
      crossAxisCount = 3;
    }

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
      itemBuilder: (context, index) {
        final item = services[index];
        return _serviceTile(item);
      },
    );
  }

  Widget _serviceTile(_HealthServiceItem item) {
    return GestureDetector(
      onTap: item.onTap, // Use the onTap callback from the item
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

class _HealthServiceItem {
  final String title;
  final IconData icon;
  final Color color;
  final VoidCallback onTap; // Added onTap callback

  _HealthServiceItem(this.title, this.icon, this.color, this.onTap);
}
