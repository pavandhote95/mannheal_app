import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mannheal/constants/HomeCustomAppBar.dart';
import '../../../../constants/AppTextStyle.dart';
import '../../../../constants/Colors.dart';
import '../controllers/order_history_controller.dart';

class OrderHistoryView extends GetView<OrderHistoryController> {
  @override
  final OrderHistoryController controller = Get.put(OrderHistoryController());
  Color getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'delivered':
        return Colors.green;
      case 'cancelled':
        return Colors.red;
      case 'pending':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: SimpleAppBar(title: "Order History"),
      body: Obx(() {
        if (controller.orderList.isEmpty) {
          return Center(
            child: Text(
              "No order history found",
              style: AppTextStyle.regular(fontSize: 16, color: AppColors.black),
            ),
          );
        }

        return ListView.separated(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          itemCount: controller.orderList.length,
          separatorBuilder: (_, __) => const SizedBox(height: 16),
          itemBuilder: (context, index) {
            final order = controller.orderList[index];
            final total = order.items.fold(0.0, (sum, item) => sum + item.price * item.quantity);

            return Container(
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12.withOpacity(0.05),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Order Date: ${order.orderDate}",
                        style: AppTextStyle.hint(fontSize: 13, color: Colors.black),
                      ),
                      Text(
                        "₹${total.toStringAsFixed(2)}",
                        style: AppTextStyle.semiBold(fontSize: 15, color: AppColors.primaryColor),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    order.address,
                    style: AppTextStyle.regular(fontSize: 13, color: AppColors.black),
                  ),
                  const SizedBox(height: 12),

                  // Items
                  ...order.items.map((item) {
                    final statusColor = getStatusColor(item.status);
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 14),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.network(
                              item.productImage,
                              width: 70,
                              height: 70,
                              fit: BoxFit.cover,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.productName,
                                  style: AppTextStyle.semiBold(fontSize: 15, color: AppColors.black),
                                ),
                                const SizedBox(height: 4),
                                Row(
                                  children: [
                                    Text(
                                      'Qty: ${item.quantity}',
                                      style: AppTextStyle.regular(fontSize: 13, color: AppColors.black),
                                    ),
                                    const SizedBox(width: 10),
                                    Text(
                                      '₹${item.price.toStringAsFixed(2)}',
                                      style: AppTextStyle.Medium(fontSize: 13, color: AppColors.primaryColor),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 6),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: statusColor.withOpacity(0.1),
                                    border: Border.all(color: statusColor),
                                    borderRadius: BorderRadius.circular(50),
                                  ),
                                  child: Text(
                                    item.status,
                                    style: AppTextStyle.label(fontSize: 11, color: statusColor),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ],
              ),
            );
          },
        );
      }),
    );
  }

}
