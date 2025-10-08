import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../constants/AppTextStyle.dart';
import '../../../constants/HomeCustomAppBar.dart';
import '../../../constants/Colors.dart'; // Import your AppColors
import '../controllers/notification_controller.dart';

class NotificationView extends GetView<NotificationController> {
  NotificationView({super.key});
  @override
  NotificationController controller = Get.put(NotificationController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: SimpleAppBar(title: 'Notification'),
      body: Obx(() {
        if (controller.notifications.isEmpty) {
          return Center(
            child: Text(
              "No notifications available",
              style: AppTextStyle.regular(fontSize: 16, color: AppColors.black),
            ),
          );
        }
        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: controller.notifications.length,
          itemBuilder: (context, index) {
            final notification = controller.notifications[index];
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.black.withOpacity(0.05),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.all(16),
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      notification.imageUrl,
                      width: 56,
                      height: 56,
                      fit: BoxFit.cover,
                    ),
                  ),
                  title: Text(
                    notification.title,
                    style: AppTextStyle.Bold(fontSize: 16, color: AppColors.black),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 4),
                      Text(
                        notification.description,
                        style: AppTextStyle.regular(fontSize: 14, color: AppColors.black),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        notification.time,
                        style: AppTextStyle.hint(fontSize: 12, color: Colors.grey),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      }),
      backgroundColor: const Color(0xFFF5F6FA),
    );
  }
}

