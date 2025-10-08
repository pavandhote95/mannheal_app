import 'dart:async';
import 'package:get/get.dart';
import 'package:mannheal/modules/bottombar/controllers/bottombar_controller.dart';
import '../../../Apiservices/api.dart';
import '../../../constants/ImageURL.dart';
import '../../../constants/custom_loader.dart';
import '../../../constants/custom_snackbar.dart';
import '../../../routes/app_pages.dart';
import '../views/home_all_custom_view.dart';

class HomeController extends GetxController {
  final count = 0.obs;
  final promotionTitle = "Best Deals on Medical Equipments Buy or Rent at Discounted Rates".obs;
  final promotionSubtitle = "Shop from trusted brands | Pan-India Delivery".obs;
  var isFabExpanded = false.obs;
  var khurakName = "Khurak".obs;
  Timer? _fabTimer;

  @override
  void onInit() {
    super.onInit();
    startAutoFabToggle();
    fetchhomeCategories();
    Future.delayed(Duration.zero, () {
      HomeAllCustomView.showWelcomePopup();
    });
  }

  void startAutoFabToggle() {
    _fabTimer = Timer.periodic(Duration(seconds: 2), (timer) {
      isFabExpanded.value = !isFabExpanded.value;
    });
  }

  @override
  void onClose() {
    _fabTimer?.cancel();
    super.onClose();
  }

  void toggleFab() {
    Get.toNamed(Routes.KHURAK);
  }

  void navigateToPage(int index) {
    final bottombarController = Get.find<BottombarController>();
    switch (index) {
      case 0: // Health and Wellness Store
        bottombarController.changeIndex(1); // Navigate to Pharmacy
        break;
      case 1: // Buy/Rent Medical Equipment
        bottombarController.changeIndex(3); // Navigate to Equipment
        break;
      case 2: // Repair Medical Equipment
        bottombarController.changeIndex(5);// Navigate to Equipment
        break;
      case 3: // Home Care (Nurse, ICU)
        bottombarController.changeIndex(2); // Navigate to Home Care
        break;
      default:
        showErrorSnackbar('Invalid selection');
    }
  }

  final List<Map<String, dynamic>> cardList = [
    {
      'title': 'Health and Wellness Store',
      'discount': 'UPTO 60% OFF',
      'image': ImageURL.homeimg1,
    },
    {
      'title': 'Buy/Rent Medical Equipments',
      'discount': 'UPTO 40% OFF',
      'image': ImageURL.homeimg1,
    },
    {
      'title': 'Repair Medical Equipment',
      'discount': '',
      'image': ImageURL.homeimg1,
    },
    {
      'title': 'Home Care (Nurse, ICU)',
      'discount': 'Starting at 399/day',
      'image': ImageURL.homeimg1,
    },
  ];

  final RxList<Map<String, String>> topCategories = <Map<String, String>>[].obs;

  final List<String> swiperImages = [
    ImageURL.homedoc1,
    ImageURL.homedoc2,
    ImageURL.homedoc3,
  ];

  final List<Map<String, String>> topGridItems = [
    {'icon': ImageURL.doctor2, 'label': 'Skin & Hair Care'},
    {'icon': ImageURL.doctor1, 'label': 'Sexual Wellness'},
    {'icon': ImageURL.doctor2, 'label': 'Baby & Mother Care'},
    {'icon': ImageURL.doctor1, 'label': 'Pet / Veterinary Products'},
    {'icon': ImageURL.doctor1, 'label': 'Supplements & Vitamins'},
    {'icon': ImageURL.doctor2, 'label': 'Personal Hygiene'},
    {'icon': ImageURL.doctor1, 'label': 'Diabetes Care'},
    {'icon': '', 'label': '+9\nView All'},
  ];

  void increment() => count.value++;

  Future<void> fetchhomeCategories() async {
    try {
      final response = await ApiService.get('category');
      if (response['status'] == true) {
        final List<dynamic> categories = response['data']['data'];
        print(response['data']['data']);
        topCategories.value = categories.map<Map<String, String>>((item) {
          return {
            'label': item['name'] ?? '',
            'image': item['image'] ?? ImageURL.homeimg1,
          };
        }).toList();
      } else {
        print(response['message']);
      }
    } catch (e) {
      // showErrorSnackbar('An error occurred: ${e.toString()}');
    }
    hideCustomLoader();
  }
}