import 'package:get/get.dart';

import '../../../constants/ImageURL.dart';
import '../../../constants/AppTextStyle.dart';
import '../../../constants/Colors.dart';

class EquipementController extends GetxController {
  //TODO: Implement EquipementController
  var selectedTabIndex = 0.obs;

  final count = 0.obs;
  @override
  void onInit() {
    super.onInit();
  }
  void updateTab(int index) {
    selectedTabIndex.value = index;
  }
  @override
  void onReady() {
    super.onReady();
  }
  /// Swiper Images
  final List<String> swiperImages = [
    ImageURL.homedoc1,
    ImageURL.homedoc2,
    ImageURL.homedoc3,
  ];
  final List<Map<String, dynamic>> featuresList = [
    {"title": "Verified Medical Equipment"},
    {"title": "Setup & Home Delivery"},
    {"title": "Certified Brands Only"},
    {"title": "Pay Monthly / Weekly"},
    {"title": "On-call Specialist Support"},
  ];
  final List<Map<String, dynamic>> cardList = [
    {
      'title': 'Hospital Furniture',
      'image': ImageURL.stethoscope,
    },
    {
      'title': 'Respiratory Devices',
      'image': ImageURL.stethoscope,
    },
    {
      'title': 'Mobility Aids',
      'image': ImageURL.stethoscope,
    },
    {
      'title': 'Diagnostic Devices',
      'image': ImageURL.stethoscope,
    },
    {
      'title': 'Orthopedic Equipment',
      'image': ImageURL.stethoscope,
    },
    {
      'title': 'Homecare Essentials',
      'image': ImageURL.stethoscope,
    },
    {
      'title': 'Baby & Mothercare',
      'image': ImageURL.stethoscope,
    },
    {
      'title': 'Pain Relief',
      'image': ImageURL.stethoscope,
    },
    {
      'title': 'Top Brands',
      'image': ImageURL.stethoscope,
    },
    {
      'title': 'Mobility Aids & Assistive Devices',
      'image': ImageURL.stethoscope,
    },
    {
      'title': 'Respiratory Care & Oxygen Therapy',
      'image': ImageURL.stethoscope,
    },
    {
      'title': 'Physiotherapy & Pain Relief Devices',
      'image': ImageURL.stethoscope,
    },
    {
      'title': 'Hospital Furniture & Home Care Beds',
      'image': ImageURL.stethoscope,
    },
    {
      'title': 'Monitoring & Diagnostic Devices',
      'image': ImageURL.stethoscope,
    },
  ];


  final List<Map<String, dynamic>> newlyCards = [
    {
      'title': 'Stethoscope',
      'image': ImageURL.Allopathicicon,
      'badge': 'Offer',
      'price': '45',
      'discountPrice': '35',
      'description': 'High-quality stethoscope for accurate diagnosis.',
    },
    {
      'title': 'BP Monitor',
      'image': ImageURL.Allopathicicon,
      'badge': 'Discount',
      'price': '80',
      'discountPrice': '60',
      'description': 'Easy-to-use blood pressure monitor with digital display.',
    },
    {
      'title': 'Thermometer',
      'image': ImageURL.Allopathicicon,
      'badge': '',
      'price': '20',
      'discountPrice': null,
      'description': 'Fast and reliable digital thermometer.',
    },
    // Repeat or add more items...
  ];
  final List<Map<String, String>> categoryList = [
    {"title": "Top Equipment", "image": ImageURL.doctorbooking}, // <- Added top equipment item
    {"title": "Dentist", "image": ImageURL.doctorbooking},
    {"title": "Cardiologist", "image": ImageURL.doctorbooking},
    {"title": "Neurologist", "image": ImageURL.doctorbooking},
    {"title": "Pediatrician", "image": ImageURL.doctorbooking},
    {"title": "ENT", "image": ImageURL.doctorbooking},
    {"title": "Skin", "image": ImageURL.doctorbooking},
    {"title": "Ortho", "image": ImageURL.doctorbooking},
  ];


  @override
  void onClose() {
    super.onClose();
  }

  void increment() => count.value++;
}
