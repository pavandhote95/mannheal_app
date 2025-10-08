import 'package:get/get.dart';


class NotificationController extends GetxController {
  var notifications = <NotificationModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchNotifications();
  }

  void fetchNotifications() {
    notifications.value = [
      NotificationModel(
        imageUrl: 'https://img.freepik.com/free-psd/colorful-assortment-pills-capsules-spilled-from-brown-glass-bottle_84443-30608.jpg?semt=ais_hybrid&w=740',
        title: 'Your order has been shipped',
        description: 'Track your order from the orders page.',
        time: '2h ago',
      ),
      NotificationModel(
        imageUrl: 'https://cdn.pixabay.com/photo/2023/10/01/14/40/medicine-8287535_1280.jpg',
        title: 'New discount available!',
        description: 'Check out our latest offers in the store.',
        time: '4h ago',
      ),
      NotificationModel(
        imageUrl: 'https://www.shutterstock.com/shutterstock/photos/1409823341/display_1500/stock-vector-various-meds-pills-capsules-blisters-glass-bottles-with-liquid-medicine-plastic-tubes-with-1409823341.jpg',
        title: 'Reminder for appointment',
        description: 'Your appointment with Dr. Smith is tomorrow.',
        time: '1d ago',
      ),
    ];
  }
}
class NotificationModel {
  final String imageUrl;
  final String title;
  final String description;
  final String time;

  NotificationModel({
    required this.imageUrl,
    required this.title,
    required this.description,
    required this.time,
  });
}
