import 'package:get/get.dart';

class LabtestslistpageController extends GetxController {
  final RxList<Map<String, dynamic>> testPackages = [
    {
      'title': 'Comprehensive Diabetes Checkup',
      'image': 'https://cdn-icons-png.flaticon.com/256/4349/4349215.png',
      'testsIncluded': 12,
      'amount': 1500,
      'off': 20,
    },
    {
      'title': 'Basic Diabetes Screening',
      'image': 'https://cdn-icons-png.flaticon.com/256/4349/4349215.png',
      'testsIncluded': 8,
      'amount': 800,
      'off': 15,
    },
    {
      'title': 'Advanced Diabetes Profile',
      'image': 'https://cdn-icons-png.flaticon.com/256/4349/4349215.png',
      'testsIncluded': 15,
      'amount': 2000,
      'off': 25,
    },
  ].obs;

  final RxList<Map<String, dynamic>> _allPackages = <Map<String, dynamic>>[].obs;
  final RxInt testsFilter = 0.obs;
  final RxInt discountFilter = 0.obs;

  @override
  void onInit() {
    super.onInit();
    _allPackages.assignAll(testPackages); // Store original list
  }

  void showSortOptions() {
    // Handled in view via bottom sheet
  }

  void showFilterOptions() {
    // Handled in view via bottom sheet
  }

  void showTopDeals() {
    Get.snackbar('Top Deals', 'Top deals will be shown here');
  }

  void addToCart(Map<String, dynamic> package) {
    Get.snackbar('Added', '${package['title']} added to cart');
  }

  void sortByPrice(String order) {
    testPackages.sort((a, b) {
      if (order == 'low_to_high') {
        return a['amount'].compareTo(b['amount']);
      } else {
        return b['amount'].compareTo(a['amount']);
      }
    });
  }

  void applyFilters() {
    testPackages.assignAll(_allPackages);
    if (testsFilter.value > 0) {
      testPackages.removeWhere((package) => package['testsIncluded'] < testsFilter.value);
    }
    if (discountFilter.value > 0) {
      testPackages.removeWhere((package) => package['off'] < discountFilter.value);
    }
  }
}