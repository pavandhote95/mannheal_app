import 'package:flutter/material.dart';

import 'package:get/get.dart';
import '../../../constants/AppTextStyle.dart';
import '../../../constants/Colors.dart';
import '../../../constants/HomeCustomAppBar.dart';
import '../../../constants/ImageURL.dart';

class ProfilequipmentorderdetalisView extends StatelessWidget {
  final Map<String, dynamic> equipmentOrder;

  const ProfilequipmentorderdetalisView({super.key, required this.equipmentOrder});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const SimpleAppBar(title: 'Equipment Order Details'),
      backgroundColor: AppColors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Order Header
            _buildOrderHeader(context),
            // Order Details
            _buildOrderDetailsCard(),
            // Tracking Section
            _buildTrackingSection(),
            // More Section
            _buildMoreSection(),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  Widget _buildOrderHeader(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.primaryColor.withOpacity(0.1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Image
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Image.asset(
                      equipmentOrder['image'] ?? ImageURL.darbarimage,
                      width: 100,
                      height: 100,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => Container(
                        width: 100,
                        height: 100,
                        decoration: BoxDecoration(
                          color: AppColors.grey.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(
                          Icons.medical_services,
                          color: AppColors.grey,
                          size: 50,
                        ),
                      ),
                    ),
                    // Status Badge Overlay
                    Positioned(
                      top: 5,
                      right: 2,
                      child: _buildStatusBadge(equipmentOrder['status']),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      equipmentOrder['name'] ?? 'Unknown',
                      style: AppTextStyle.Bold(fontSize: 20, color: AppColors.black),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Order ID: ${equipmentOrder['id'] ?? 'N/A'}',
                      style: AppTextStyle.regular(fontSize: 14, color: AppColors.textHintColor),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildOrderDetailsCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      child: Card(
        elevation: 3,
        color: AppColors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Order Details',
                style: AppTextStyle.Bold(fontSize: 18, color: AppColors.black),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: _buildDetailItem('Category', equipmentOrder['category'] ?? 'N/A'),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildDetailItem(
                        'Price', '\$${equipmentOrder['price']?.toStringAsFixed(2) ?? '0.00'}'),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: _buildDetailItem('Quantity', equipmentOrder['quantity']?.toString() ?? '0'),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildDetailItem('Delivery Time', equipmentOrder['deliveryTime'] ?? 'N/A'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailItem(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTextStyle.regular(fontSize: 14, color: AppColors.textHintColor),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: AppTextStyle.semiBold(fontSize: 14, color: AppColors.black),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }

  Widget _buildTrackingSection() {
    final status = equipmentOrder['status']?.toLowerCase() ?? 'unknown';
    final steps = <Map<String, Object>>[
      {'title': 'Order Placed', 'completed': true},
      {'title': 'Processing', 'completed': status != 'pending'},
      {'title': 'In Transit', 'completed': status == 'in transit' || status == 'delivered'},
      {'title': 'Delivered', 'completed': status == 'delivered'},
    ];

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      child: Card(
        elevation: 3,
        color: AppColors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Order Tracking',
                style: AppTextStyle.Bold(fontSize: 18, color: AppColors.black),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: steps.asMap().entries.map((entry) {
                  final step = entry.value;
                  final isCompleted = step['completed'] == true;
                  return Expanded(
                    child: Column(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: isCompleted
                                ? AppColors.primaryColor
                                : AppColors.grey.withOpacity(0.3),
                            boxShadow: [
                              BoxShadow(
                                color: isCompleted
                                    ? AppColors.primaryColor.withOpacity(0.3)
                                    : AppColors.grey.withOpacity(0.2),
                                blurRadius: 4,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Icon(
                            isCompleted ? Icons.check : Icons.circle,
                            size: 20,
                            color: AppColors.white,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          step['title'] as String,
                          style: AppTextStyle.regular(
                            fontSize: 12,
                            color: isCompleted ? AppColors.black : AppColors.grey,
                          ),
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 8),
              // Progress Line
              LayoutBuilder(
                builder: (context, constraints) {
                  final stepWidth = constraints.maxWidth / steps.length;
                  return Stack(
                    children: [
                      Container(
                        height: 4,
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        color: AppColors.grey.withOpacity(0.3),
                      ),
                      Container(
                        height: 4,
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        width: stepWidth * _getProgressStep(status),
                        decoration: BoxDecoration(
                          color: AppColors.primaryColor,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMoreSection() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      child: Card(
        elevation: 3,
        color: AppColors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'More Information',
                style: AppTextStyle.Bold(fontSize: 18, color: AppColors.black),
              ),
              const SizedBox(height: 12),
              _buildDetailItem('Order Date', '2025-05-10'), // Placeholder
              const SizedBox(height: 12),
              _buildDetailItem('Payment Method', 'Credit Card'), // Placeholder
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Get.snackbar(
                          'Support',
                          'Contacting support for order ${equipmentOrder['id']}',
                          snackPosition: SnackPosition.BOTTOM,
                          backgroundColor: AppColors.primaryColor,
                          colorText: AppColors.white,
                        );
                      },
                      icon: const Icon(Icons.support_agent, size: 20, color: AppColors.white),
                      label: Text(
                        'Contact Support',
                        style: AppTextStyle.semiBold(fontSize: 10, color: AppColors.white),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryColor,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 1),
                      ),
                    ),
                  ),
                  const SizedBox(width: 5),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {
                        Get.snackbar(
                          'Reorder',
                          'Reordering ${equipmentOrder['name']}',
                          snackPosition: SnackPosition.BOTTOM,
                          backgroundColor: AppColors.primaryColor,
                          colorText: AppColors.white,
                        );
                      },
                      icon: const Icon(Icons.refresh, size: 20, color: AppColors.primaryColor),
                      label: Text(
                        'Reorder',
                        style: AppTextStyle.semiBold(fontSize: 10, color: AppColors.primaryColor),
                      ),
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: AppColors.primaryColor),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        padding: const EdgeInsets.symmetric(vertical: 10),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatusBadge(String? status) {
    final statusText = status ?? 'Unknown';
    final statusColor = _getStatusColor(statusText);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 1),
      decoration: BoxDecoration(
        color: statusColor.withOpacity(0.9),
        borderRadius: BorderRadius.circular(5),
        boxShadow: [
          BoxShadow(
            color: statusColor.withOpacity(0.3),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Text(
        statusText,
        style: AppTextStyle.semiBold(fontSize: 8, color: AppColors.white),
      ),
    );
  }

  Color _getStatusColor(String? status) {
    switch (status?.toLowerCase()) {
      case 'delivered':
        return AppColors.green;
      case 'in transit':
        return AppColors.blue;
      case 'pending':
        return AppColors.orange;
      default:
        return AppColors.grey;
    }
  }

  double _getProgressStep(String status) {
    switch (status.toLowerCase()) {
      case 'pending':
        return 1.0;
      case 'in transit':
        return 3.0;
      case 'delivered':
        return 4.0;
      default:
        return 0.0;
    }
  }
}