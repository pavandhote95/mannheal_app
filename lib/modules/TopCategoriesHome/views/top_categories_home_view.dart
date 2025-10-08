import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../constants/AppTextStyle.dart';
import '../../../constants/HomeCustomAppBar.dart';
import '../../../constants/Colors.dart';
import '../controllers/top_categories_home_controller.dart';

class TopCategoriesHomeView extends GetView<TopCategoriesHomeController> {
  const TopCategoriesHomeView({super.key});

  @override
  Widget build(BuildContext context) {
    // Initialize controller
    Get.put(TopCategoriesHomeController());
    final media = MediaQuery.of(context);
    final screenWidth = media.size.width;

    return Scaffold(
      appBar: const SimpleAppBar(title: 'All Categories'),
      backgroundColor: AppColors.white,
      body: Obx(() => controller.topCategories.isEmpty
          ? _buildEmptyState()
          : GridView.builder(
        padding: const EdgeInsets.all(10),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: screenWidth > 600 ? 4 : 3, // 2 or 3 columns
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          childAspectRatio: 1, // Adjust for image and text
        ),
        itemCount: controller.topCategories.length,
        itemBuilder: (context, index) {
          final category = controller.topCategories[index];
          return _buildCategoryItem(category);
        },
      )),
    );
  }

  // Empty state widget
  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.category_outlined,
            size: 60,
            color: AppColors.grey.withOpacity(0.5),
          ),
          const SizedBox(height: 12),
          Text(
            'No Categories Found',
            style: AppTextStyle.Bold(fontSize: 18, color: AppColors.grey),
          ),
          const SizedBox(height: 6),
          Text(
            'Check back later for available categories!',
            style: AppTextStyle.regular(fontSize: 14, color: AppColors.textHintColor),
          ),
        ],
      ),
    );
  }

  // Category item widget
  Widget _buildCategoryItem(Map<String, dynamic> category) {
    return GestureDetector(
      onTap: () {
        // Placeholder for navigation or action
        Get.snackbar(
          'Category',
          'Selected ${category['label']}',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: AppColors.primaryColor,
          colorText: AppColors.white,
        );
        // Example: Navigate to category details
        // Get.to(() => CategoryDetailsPage(categoryId: category['id']));
      },
      child: Column(
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(8),
              boxShadow: [
                BoxShadow(
                  color: AppColors.themelight.withOpacity(0.5),
                  blurRadius: 1,
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Image.asset(
                category['image'] ?? 'assets/images/placeholder.png',
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Icon(
                  Icons.image_not_supported,
                  color: AppColors.grey,
                  size: 40,
                ),
              ),
            ),
          ),
          const SizedBox(height: 4),
          Expanded(
            child: Text(
              category['label'] ?? 'Unknown',
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: AppTextStyle.Medium(
                color: AppColors.black,
                fontSize: 12, // Slightly larger for readability
              ),
            ),
          ),
        ],
      ),
    );
  }
}