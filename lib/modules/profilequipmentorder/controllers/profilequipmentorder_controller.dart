import 'package:get/get.dart';

class ProfilequipmentorderController extends GetxController {
  //TODO: Implement ProfilequipmentorderController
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
        'id': 'EQUIP001',
        'name': 'Wheelchair',
        'image': 'assets/images/wheelchair.png',
        'category': 'Mobility Aid',
        'price': 199.99,
        'quantity': 1,
        'status': 'Delivered',
        'deliveryTime': '2025-05-18 14:00',
      },
      {
        'id': 'EQUIP002',
        'name': 'Oxygen Concentrator',
        'image': 'assets/images/oxygen_concentrator.png',
        'category': 'Respiratory Equipment',
        'price': 799.49,
        'quantity': 1,
        'status': 'In Transit',
        'deliveryTime': '2025-05-20 09:30',
      },
      {
        'id': 'EQUIP003',
        'name': 'Blood Pressure Monitor',
        'image': 'assets/images/bp_monitor.png',
        'category': 'Diagnostic Equipment',
        'price': 49.99,
        'quantity': 2,
        'status': 'Pending',
        'deliveryTime': '2025-05-22 11:00',
      },
    ]);
  }
}

