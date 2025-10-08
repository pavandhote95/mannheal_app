import 'package:get/get.dart';
import '../../../Apiservices/api.dart';
import '../../../constants/custom_loader.dart';
import '../../../constants/custom_snackbar.dart';

class KhurakController extends GetxController {
  final count = 0.obs;

  /// Observable list for combos
  final comboList = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    khurakcombos();
  }

  Future<void> khurakcombos() async {
    try {
      final response = await ApiService.get('rendom-product?limit=5');
      if (response['status'] == true) {
        final List<dynamic> data = response['data']['data'];
        comboList.assignAll(data.map((item) {
          return {
            'name': item['title'] ?? '',
            'image': item['image'] ?? '',
            'description': item['description'] ?? '',
            'price': "₹${item['price'] ?? ''}",
          };
        }).toList());
      } else {
        showErrorSnackbar(response['message'] ?? 'Failed to load categories');
      }
    } catch (e) {
      showErrorSnackbar('An error occurred: ${e.toString()}');
    }
  }

  void increment() => count.value++;
}
