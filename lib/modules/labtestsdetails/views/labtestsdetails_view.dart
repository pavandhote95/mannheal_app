import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../constants/AppTextStyle.dart';
import '../../../constants/Colors.dart';
import '../../../constants/HomeCustomAppBar.dart';
import '../../../customfaction/CustomButton.dart';
import '../controllers/labtestsdetails_controller.dart';

class LabtestsdetailsView extends StatelessWidget {
  final LabtestsdetailsController controller =
  Get.put(LabtestsdetailsController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: SimpleAppBar(
        title: controller.testDetails['title'] ?? 'Test Details',
        color: AppColors.labtheme,
      ),
      body: Obx(
            () => SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Test Image
              Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    controller.testDetails['image'] ?? 'https://cdn-icons-png.flaticon.com/256/4349/4349215.png',
                    width: 150,
                    height: 150,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      width: 150,
                      height: 150,
                      color: AppColors.labtheme.withOpacity(0.2),
                      child: const Icon(
                        Icons.image_not_supported,
                        color: AppColors.labtheme,
                        size: 50,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              // Test Name
              Text(
                controller.testDetails['title'] ?? 'Test Name',
                style: AppTextStyle.Bold(fontSize: 20),
              ),
              const SizedBox(height: 8),
              // Description
              Text(
                controller.testDetails['description'] ?? 'No description available',
                style: AppTextStyle.regular(color: AppColors.grey, fontSize: 14),
              ),
              const SizedBox(height: 12),
              // Tests Included
              Text(
                '${controller.testDetails['testsIncluded'] ?? 0} Tests Included',
                style: AppTextStyle.regular(fontSize: 14,color: AppColors.black,),
              ),
              const SizedBox(height: 8),
              // Booked Recently
              Text(
                'Booked ${controller.testDetails['bookedCount'] ?? 0} times recently',
                style: AppTextStyle.regular(color: AppColors.grey, fontSize: 14),
              ),
              const SizedBox(height: 12),
              // Price and Discount
              Row(
                children: [
                  Text(
                    '₹${controller.testDetails['amount'] ?? 0}',
                    style: AppTextStyle.Bold(color: AppColors.labtheme, fontSize: 18),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '${controller.testDetails['off'] ?? 0}% Off',
                    style: AppTextStyle.regular(color: Colors.green, fontSize: 14),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              CustomButton(text: 'Add to Cart', onTap: () => controller.addToCart(), backgroundColor:  AppColors.labtheme, textColor: AppColors.white)
              // Add to Cart Button

              , SizedBox(height: 16),
              // Next Slot
              Text(
                'Next Slot: ${controller.testDetails['nextSlot'] ?? 'Not available'}',
                style: AppTextStyle.regular(fontSize: 14,color: Colors.black),
              ),
              const SizedBox(height: 8),
              // Reports Availability
              Text(
                'Reports available within 39 hours',
                style: AppTextStyle.regular(color: AppColors.grey, fontSize: 14),
              ),
              const SizedBox(height: 8),
              // Preparation
              Text(
                'No preparation required',
                style: AppTextStyle.regular(color: AppColors.grey, fontSize: 14),
              ),
              const SizedBox(height: 16),
              // More About This Test
              Text(
                'More About This Test',
                style: AppTextStyle.Bold(fontSize: 16),
              ),
              const SizedBox(height: 8),
              Text(
                'Suitable for: ${controller.testDetails['suitability'] ?? 'Blood Test, Male & Female, 7+ years'}',
                style: AppTextStyle.regular(fontSize: 14,color: AppColors.black),
              ),
              const SizedBox(height: 16),
              // Recently Viewed
              Text(
                'Recently Viewed by You',
                style: AppTextStyle.Bold(fontSize: 16,color: AppColors.black, ),
              ),
              const SizedBox(height: 8),
              Text(
                'This test was viewed recently in your session.',
                style: AppTextStyle.regular(color: AppColors.black, fontSize: 14),
              ),
              const SizedBox(height: 16),
              // Explore Health Essentials
              Text(
                'Explore Health Essentials',
                style: AppTextStyle.Bold(fontSize: 16,color: AppColors.black),
              ),
              const SizedBox(height: 8),
              SizedBox(
                height: 120,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: controller.healthEssentials.length,
                  itemBuilder: (context, index) {
                    final essential = controller.healthEssentials[index];
                    return Padding(
                      padding: const EdgeInsets.only(right: 8.0),
                      child: Column(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.network(
                              essential['image'],
                              width: 80,
                              height: 80,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) => Container(
                                width: 80,
                                height: 80,
                                color: AppColors.labtheme.withOpacity(0.2),
                                child: const Icon(Icons.image_not_supported),
                              ),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            essential['title'],
                            style: AppTextStyle.regular(fontSize: 12,color: AppColors.black),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),

              // Recommended by Dr.
              Text(
                'Recommended by Dr. ${controller.testDetails['recommendedBy'] ?? 'N/A'}',
                style: AppTextStyle.Bold(fontSize: 16,),
              ),
              const SizedBox(height: 8),
              Text(
                controller.testDetails['recommendationDescription'] ??
                    'No recommendation details available.',
                style: AppTextStyle.regular(color: AppColors.grey, fontSize: 14),
              ),
              const SizedBox(height: 16),
              // Category
              Text(
                'Category: ${controller.testDetails['category'] ?? 'N/A'}',
                style: AppTextStyle.Bold(fontSize: 16),
              ),
              const SizedBox(height: 16),
              // FAQ Section
              Text(
                'Frequently Asked Questions',
                style: AppTextStyle.Bold(fontSize: 16),
              ),
              const SizedBox(height: 8),
              ...controller.faqs.map((faq) => ExpansionTile(
                title: Text(
                  faq['question']!,
                  style: AppTextStyle.regular(fontSize: 14,color: AppColors.black),
                ),
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                    child: Text(
                      faq['answer']!,
                      style: AppTextStyle.regular(color: AppColors.grey, fontSize: 14),
                    ),
                  ),
                ],
              )),
            ],
          ),
        ),
      ),
    );
  }
}