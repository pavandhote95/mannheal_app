import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../constants/AppTextStyle.dart';
import '../../../constants/Colors.dart';
import '../../../constants/HomeCustomAppBar.dart';
import '../../labtestsdetails/views/labtestsdetails_view.dart';
import '../controllers/labtestslistpage_controller.dart';

class LabtestslistpageView extends StatelessWidget {
  final LabtestslistpageController controller =
  Get.put(LabtestslistpageController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: SimpleAppBar(
        title: 'Diabetes Checkup',
        color: AppColors.labtheme,
      ),
      body: Column(
        children: [
          // Sort By, Filter, and Top Deals Section
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                _buildActionButton(
                  icon: Icons.sort,
                  label: 'Sort By',
                  onPressed: () => _showSortBottomSheet(context),
                ),
                     SizedBox(width: 10,),
                _buildActionButton(
                  icon: Icons.local_offer,
                  label: 'Top Deals',
                  onPressed: controller.showTopDeals,
                ),  SizedBox(width: 10,),
                _buildActionButton(
                  icon: Icons.my_library_add,
                  label: 'Tests',
                  onPressed: controller.showTopDeals,
                ),
              ],
            ),
          ),
          // Test Packages List
          Expanded(
            child: Obx(
                  () => ListView.builder(
                padding: const EdgeInsets.all(16.0),
                itemCount: controller.testPackages.length,
                itemBuilder: (context, index) {
                  final package = controller.testPackages[index];
                  return _buildTestPackageCard(package);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required VoidCallback onPressed,
  }) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.labtheme.withOpacity(0.8),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(5),
        ),
      ),
      child: Row(
        children: [
          Icon(icon, color: AppColors.white, size: 20),
          const SizedBox(width: 4),
          Text(
            label,
            style: AppTextStyle.regular(color: AppColors.white),
          ),
        ],
      ),
    );
  }

  Widget _buildTestPackageCard(Map<String, dynamic> package) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10.0),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
      elevation: 1,
      color: AppColors.white,
      child: GestureDetector(
        onTap:  () => Get.to(() => LabtestsdetailsView()),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Image
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  package['image'],
                  width: 80,
                  height: 80,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    width: 80,
                    height: 80,
                    color: AppColors.labtheme.withOpacity(0.2),
                    child: const Icon(
                        Icons.image_not_supported, color: AppColors.labtheme),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              // Details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      package['title'],
                      style: AppTextStyle.Bold(fontSize: 15),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${package['testsIncluded']} Tests Included',
                      style: AppTextStyle.regular(
                          color: AppColors.grey, fontSize: 12),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Text(
                          '₹${package['amount']}',
                          style: AppTextStyle.Bold(color: AppColors.labtheme),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          '${package['off']}% Off',
                          style: AppTextStyle.regular(color: Colors.green),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Reports within 20 hours',
                      style: AppTextStyle.regular(
                          color: AppColors.grey, fontSize: 12),
                    ),
                  ],
                ),
              ),
              // Add Button

            ],
          ),
        ),
      ),
    );
  }

  void _showSortBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(10)),
      ),
      builder: (context) => Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Sort By',
              style: AppTextStyle.Bold(fontSize: 18,color: AppColors.black
              ),
            ),
            const SizedBox(height: 16),
            ListTile(
              title: Text(
                'Price: Low to High',
                style: AppTextStyle.regular(color: AppColors.black),
              ),
              onTap: () {
                controller.sortByPrice('low_to_high');
                Get.back();
              },
            ),
            ListTile(
              title: Text(
                'Price: High to Low',
                style: AppTextStyle.regular(color: AppColors.black),
              ),
              onTap: () {
                controller.sortByPrice('high_to_low');
                Get.back();
              },
            ),
          ],
        ),
      ),
    );
  }

}