import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../constants/AppTextStyle.dart';
import '../../../constants/HomeCustomAppBar.dart';
import '../../../constants/Colors.dart';
import '../../../constants/ImageURL.dart';
import '../controllers/medicine_orders_controller.dart';
import 'Order_Details_Page.dart';

class MedicineOrdersPage extends GetView<MedicineOrdersController> {
  const MedicineOrdersPage({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(MedicineOrdersController());
    return Scaffold(
      appBar: const SimpleAppBar(title: 'Medicine Orders'),
      backgroundColor: AppColors.white,
      body: Obx(() => controller.orders.isEmpty
          ? _buildEmptyState()
          : ListView.builder(
              padding: const EdgeInsets.all(12), // Reduced padding
              itemCount: controller.orders.length,
              itemBuilder: (context, index) {
                final order = controller.orders[index];
                return _buildOrderCard(order);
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
            Icons.shopping_cart_outlined,
            size: 60, // Reduced size
            color: AppColors.grey.withOpacity(0.5),
          ),
          const SizedBox(height: 12),
          Text(
            'No Orders Found',
            style: AppTextStyle.Bold(fontSize: 18, color: AppColors.grey),
          ),
          const SizedBox(height: 6),
          Text(
            'Start shopping!',
            style: AppTextStyle.regular(
                fontSize: 14, color: AppColors.textHintColor),
          ),
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: () {
              Get.toNamed('/shop'); // Adjust route
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            ),
            child: Text(
              'Shop Now',
              style:
                  AppTextStyle.semiBold(fontSize: 14, color: AppColors.black),
            ),
          ),
        ],
      ),
    );
  }

  // Order card widget
  Widget _buildOrderCard(Map<String, dynamic> order) {
    return GestureDetector(
      onTap: () {
        Get.to(
            () => OrderDetailsPage(order: order)); // Navigate to details page
      },
      child: Card(
        elevation: 2,
        // Reduced elevation
        color: AppColors.white,
        margin: const EdgeInsets.only(bottom: 12),
        // Reduced margin
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10), // Slightly smaller radius
        ),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: AppColors.white,
          ),
          child: Padding(
            padding: const EdgeInsets.all(12), // Reduced padding
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Image
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    order['image'] ?? ImageURL.darbarimage,
                    width: 60, // Smaller image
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
                        size: 30, // Smaller icon
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12), // Reduced spacing
                // Details
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Name
                      Text(
                        order['name'] ?? 'Unknown',
                        style: AppTextStyle.Bold(
                            fontSize: 16, color: AppColors.black),
                        // Smaller font
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4), // Reduced spacing
                      // Line Item Name
                      Text(
                        order['lineItemName'] ?? 'N/A',
                        style: AppTextStyle.regular(
                            fontSize: 12,
                            color: AppColors.textHintColor), // Smaller font
                      ),
                      const SizedBox(height: 6),
                      // Price and Quantity
                      Row(
                        children: [
                          Text(
                            '\$${order['price']?.toStringAsFixed(2) ?? '0.00'}',
                            style: AppTextStyle.semiBold(
                                fontSize: 14,
                                color: AppColors.greenDark), // Smaller font
                          ),
                          const SizedBox(width: 12), // Reduced spacing
                          Text(
                            'Qty: ${order['quantity'] ?? 0}',
                            style: AppTextStyle.regular(
                                fontSize: 12, color: AppColors.textHintColor),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      // Status Badge
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _buildStatusBadge(order['status']),
                          Row(
                            children: [
                              Icon(
                                Icons.local_shipping,
                                size: 14, // Smaller icon
                                color: AppColors.textHintColor,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                order['deliveryTime'] ?? 'N/A',
                                style: AppTextStyle.regular(
                                    fontSize: 12,
                                    color: AppColors.textHintColor),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      // Delivery Time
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
      // Smaller padding
      decoration: BoxDecoration(
        color: statusColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(6), // Smaller radius
        border: Border.all(color: statusColor.withOpacity(0.5)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            _getStatusIcon(statusText),
            size: 14, // Smaller icon
            color: statusColor,
          ),
          const SizedBox(width: 4),
          Text(
            statusText,
            style: AppTextStyle.semiBold(
                fontSize: 10, color: statusColor), // Smaller font
          ),
        ],
      ),
    );
  }

  // Helper method to determine status color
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

  // Helper method to determine status icon
  IconData _getStatusIcon(String? status) {
    switch (status?.toLowerCase()) {
      case 'delivered':
        return Icons.check_circle;
      case 'in transit':
        return Icons.local_shipping;
      case 'pending':
        return Icons.hourglass_empty;
      default:
        return Icons.info;
    }
  }
}
