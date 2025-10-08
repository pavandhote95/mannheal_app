import 'package:get/get.dart';

import '../../../constants/ImageURL.dart';


class MedicineOrdersController extends GetxController {
  // Observable list of orders
  final RxList<Map<String, dynamic>> orders = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    // Load sample data
    loadSampleOrders();
  }

  void loadSampleOrders() {
    orders.assignAll([
      {
        'id': 'ORD001',
        'name': 'Paracetamol 500mg',
        'image': ImageURL.darbarimage, // Ensure this asset exists
        'price': 10.99,
        'status': 'Delivered',
        'quantity': 2,
        'lineItemName': 'Pain Relief',
        'deliveryTime': '2025-05-15 14:30',
      },
      {
        'id': 'ORD002',
        'name': 'Ibuprofen 200mg',
        'image': ImageURL.darbarimage, // Ensure this asset exists
        'price': 15.49,
        'status': 'In Transit',
        'quantity': 1,
        'lineItemName': 'Anti-Inflammatory',
        'deliveryTime': '2025-05-20 10:00',
      },
      {
        'id': 'ORD003',
        'name': 'Amoxicillin 250mg',
        'image': ImageURL.darbarimage, // Ensure this asset exists
        'price': 22.99,
        'status': 'Pending',
        'quantity': 3,
        'lineItemName': 'Antibiotic',
        'deliveryTime': '2025-05-22 16:45',
      },
    ]);
  }
}