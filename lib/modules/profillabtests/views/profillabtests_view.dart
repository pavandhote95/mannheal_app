import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../constants/AppTextStyle.dart';
import '../../../constants/HomeCustomAppBar.dart';
import '../../../constants/Colors.dart';
import '../../../constants/ImageURL.dart';
import '../../profileLabTestDetails/views/profile_lab_test_details_view.dart';
import '../controllers/profillabtests_controller.dart';


  class LabTestsPage extends GetView<LabTestsController> {
  const LabTestsPage({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(LabTestsController());
    return Scaffold(
      appBar: const SimpleAppBar(title: 'Lab Tests'),
      backgroundColor: AppColors.white,
      body: Obx(() => controller.labTests.isEmpty
          ? _buildEmptyState()
          : ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: controller.labTests.length,
        itemBuilder: (context, index) {
          final labTest = controller.labTests[index];
          return _buildLabTestCard(labTest);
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
            Icons.medical_services_outlined,
            size: 60,
            color: AppColors.grey.withOpacity(0.5),
          ),
          const SizedBox(height: 12),
          Text(
            'No Lab Tests Found',
            style: AppTextStyle.Bold(fontSize: 18, color: AppColors.grey),
          ),
          const SizedBox(height: 6),
          Text(
            'Book a lab test now!',
            style: AppTextStyle.regular(fontSize: 14, color: AppColors.textHintColor),
          ),
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: () {
              Get.toNamed('/book-lab-test'); // Adjust route
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            ),
            child: Text(
              'Book Now',
              style: AppTextStyle.semiBold(fontSize: 14, color: AppColors.black),
            ),
          ),
        ],
      ),
    );
  }

  // Lab test card widget
  Widget _buildLabTestCard(Map<String, dynamic> labTest) {
    return GestureDetector(
      onTap: () {
        Get.to(() => ProfilLabTestDetailsView(labTest: labTest));      },
      child: Card(
        elevation: 2,
        color: AppColors.white,
        margin: const EdgeInsets.only(bottom: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: AppColors.white,
          ),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Image
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    labTest['image'] ?? ImageURL.darbarimage,
                    width: 60,
                    height: 60,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        color: AppColors.grey.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(
                        Icons.medical_services,
                        color: AppColors.grey,
                        size: 30,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                // Details
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Name
                      Text(
                        labTest['name'] ?? 'Unknown',
                        style: AppTextStyle.Bold(fontSize: 16, color: AppColors.black),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      // Category
                      Text(
                        labTest['category'] ?? 'N/A',
                        style: AppTextStyle.regular(
                            fontSize: 12, color: AppColors.textHintColor),
                      ),
                      const SizedBox(height: 6),
                      // Price and Quantity
                      Row(
                        children: [
                          Text(
                            '\$${labTest['price']?.toStringAsFixed(2) ?? '0.00'}',
                            style: AppTextStyle.semiBold(
                                fontSize: 14, color: AppColors.greenDark),
                          ),
                          const SizedBox(width: 12),
                          Text(
                            'Qty: ${labTest['quantity'] ?? 0}',
                            style: AppTextStyle.regular(
                                fontSize: 12, color: AppColors.textHintColor),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      // Status and Schedule Time
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _buildStatusBadge(labTest['status']),
                          Row(
                            children: [
                              Icon(
                                Icons.schedule,
                                size: 14,
                                color: AppColors.textHintColor,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                labTest['scheduleTime'] ?? 'N/A',
                                style: AppTextStyle.regular(
                                    fontSize: 12, color: AppColors.textHintColor),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Status badge widget
  Widget _buildStatusBadge(String? status) {
    final statusText = status ?? 'Unknown';
    final statusColor = _getStatusColor(statusText);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: statusColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: statusColor.withOpacity(0.5)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            _getStatusIcon(statusText),
            size: 14,
            color: statusColor,
          ),
          const SizedBox(width: 4),
          Text(
            statusText,
            style: AppTextStyle.semiBold(fontSize: 10, color: statusColor),
          ),
        ],
      ),
    );
  }

  // Helper method to determine status color
  Color _getStatusColor(String? status) {
    switch (status?.toLowerCase()) {
      case 'completed':
        return AppColors.green;
      case 'scheduled':
        return AppColors.blue;
      case 'pending':
        return AppColors.orange;
      default:
        return AppColors.grey;
    }
  }

  // Helper method to determine status icon
  IconData _getStatusIcon(String? status) {
    switch (status?.toLowerCase()) {
      case 'completed':
        return Icons.check_circle;
      case 'scheduled':
        return Icons.schedule;
      case 'pending':
        return Icons.hourglass_empty;
      default:
        return Icons.info;
    }
  }
}