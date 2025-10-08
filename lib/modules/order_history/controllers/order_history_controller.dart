import 'package:get/get.dart';

class OrderHistoryController extends GetxController {
  var orderList = <Order>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchOrderHistory();
  }

  void fetchOrderHistory() {
    orderList.value = [
      Order(
        orderDate: "2025-05-20",
        address: "221B Baker Street, London",
        items: [
          OrderItem(
            productName: "Paracetamol 500mg",
            productImage: "https://t4.ftcdn.net/jpg/02/76/80/31/360_F_276803150_yUZGcTLjJErZdmLw0GhDzARQY91S6yrv.jpg",
            quantity: 2,
            price: 40.0,
            status: "Delivered",
          ),
          OrderItem(
            productName: "Vitamin D Capsules",
            productImage: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQxMgLG2sb86NyZqHQp65f1dbNi0SYRwm7bjQ&s",
            quantity: 1,
            price: 120.0,
            status: "Cancelled",
          ),
        ],
      ),
      Order(
        orderDate: "2025-05-18",
        address: "Gandhi Nagar, Delhi - 110031",
        items: [
          OrderItem(
            productName: "Cough Syrup",
            productImage: "https://img.freepik.com/free-psd/colorful-assortment-pills-capsules-spilled-from-brown-glass-bottle_84443-30608.jpg",
            quantity: 1,
            price: 75.0,
            status: "Pending",
          ),
        ],
      ),
    ];
  }
}

class OrderItem {
  final String productName;
  final String productImage;
  final int quantity;
  final double price;
  final String status;

  OrderItem({
    required this.productName,
    required this.productImage,
    required this.quantity,
    required this.price,
    required this.status,
  });
}

class Order {
  final String orderDate;
  final String address;
  final List<OrderItem> items;

  Order({
    required this.orderDate,
    required this.address,
    required this.items,
  });
}
