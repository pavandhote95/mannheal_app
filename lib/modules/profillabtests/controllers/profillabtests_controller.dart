import 'package:get/get.dart';

import '../../../constants/ImageURL.dart';

class LabTestsController extends GetxController {
  // Observable list of lab tests
  final RxList<Map<String, dynamic>> labTests = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    // Load sample data
    loadSampleLabTests();
  }

  void loadSampleLabTests() {
    labTests.assignAll([
      {
        'id': 'LAB001',
        'name': 'Complete Blood Count',
        'image': ImageURL.darbarimage, // Ensure this asset exists
        'category': 'Blood Test',
        'price': 25.99,
        'quantity': 1,
        'status': 'Completed',
        'scheduleTime': '2025-05-16 09:00',
      },
      {
        'id': 'LAB002',
        'name': 'Thyroid Panel',
        'image': ImageURL.darbarimage, // Ensure this asset exists
        'category': 'Hormone Test',
        'price': 45.49,
        'quantity': 1,
        'status': 'Scheduled',
        'scheduleTime': '2025-05-21 11:30',
      },
      {
        'id': 'LAB003',
        'name': 'Lipid Profile',
        'image': ImageURL.darbarimage, // Ensure this asset exists
        'category': 'Cholesterol Test',
        'price': 30.99,
        'quantity': 1,
        'status': 'Pending',
        'scheduleTime': '2025-05-23 14:00',
      },
    ]);
  }
}