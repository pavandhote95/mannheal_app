import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mannheal/constants/Colors.dart';
import '../../../constants/AppTextStyle.dart';
import '../../../constants/ImageURL.dart';
import '../controllers/bottombar_controller.dart';

class BottombarView extends GetView<BottombarController> {
  const BottombarView({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() => Scaffold(
          body: controller.pages[controller.selectedIndex.value],
          bottomNavigationBar: Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: AppColors.black.withOpacity(0.1),
                  blurRadius: 5,
                  offset: Offset(0, -1),
                ),
              ],
            ),
            child: SafeArea(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildNavItem(ImageURL.home, 'Home', 0),
                  _buildNavItem(ImageURL.stethoscope, 'Pharmacy', 1),
                  _buildNavItem(ImageURL.homecare, 'Home Care', 2),
                  _buildNavItem(ImageURL.medicalequipment, 'Equipment', 3),
                  _buildNavItem(ImageURL.user, 'Profile', 4),
                ],
              ),
            ),
          ),
        ));
  }

  Widget _buildNavItem(String assetPath, String label, int index) {
    final isSelected = controller.selectedIndex.value == index;

    return GestureDetector(
      onTap: () => controller.changeIndex(index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(
            assetPath,
            height: 24,
            width: 24,
            color: isSelected ? AppColors.themedark : AppColors.themelight,
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: isSelected
                ? AppTextStyle.Bold(color: AppColors.themedark, fontSize: 12)
                : AppTextStyle.Medium(color: AppColors.black, fontSize: 12),
          ),
        ],
      ),
    );
  }
}