import 'package:get/get.dart';

import '../../../constants/ImageURL.dart';
import '../../../constants/ListHomeCarePrice.dart';
import '../../../models/homeCarePriceModel.dart';

class HomeCareController extends GetxController {
  //TODO: Implement LabtestsController

  final count = 0.obs;

  // Home Care Price

  var selectedIndex = 0.obs;

  final tabs = [
    "All Plans",
    "Basic Care",
    "Medical Care",
    "Specialized",
    "Recovery",
  ];

  List<CarePlan> get filteredPlans {
    if (selectedIndex.value == 0) return carePlans;
    return [carePlans[selectedIndex.value]];
  }

  void changeTab(int index) {
    selectedIndex.value = index;
  }


  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }
  final List<String> swiperImages = [
    ImageURL.homedoc1,
    ImageURL.homedoc2,
    ImageURL.homedoc3,
  ];

  final List<Map<String, dynamic>> essentialsCards = [
    {
      'image': ImageURL.doctorbooking,
      'title': 'Blood Glucose',
      'color': 0xFFE3F2FD, // Light Blue
    },
    {
      'image': ImageURL.doctorbooking,
      'title': 'Heart Health',
      'color': 0xFFFFF3E0, // Light Orange
    },
    {
      'image': ImageURL.doctorbooking,
      'title': 'Liver health',
      'color': 0xFFE8F5E9, // Light Green
    },
    {
      'image': ImageURL.doctorbooking,
      'title': 'Blood Health',
      'color': 0xFFFFEBEE, // Light Red
    },

  ];
  final List<Map<String, dynamic>> newlyCards = [
    {
      'image': ImageURL.doctorbooking,
      'title': 'Vitamin Deficiency',
      'color': 0xFFE3F2FD, // Light Blue
    },
    {
      'image': ImageURL.doctorbooking,
      'title': 'Female Fertility',
      'color': 0xFFFFF3E0, // Light Orange
    },
    {
      'image': ImageURL.doctorbooking,
      'title': 'Male Fertility',
      'color': 0xFFE8F5E9, // Light Green
    },
    {
      'image': ImageURL.doctorbooking,
      'title': 'Weight Management',
      'color': 0xFFFFEBEE, // Light Red
    },

  ];

  final List<Map<String, String>> services = [
    {
      "title": "ICU Nurse at Home",
      'image': ImageURL.Allopathicicon,
      "rating": "4.8",
      "patients": "5000",
      "price": "₹499",
    },
    {
      "title": "Physiotherapy",
      'image': ImageURL.Allopathicicon,
      "rating": "4.7",
      "patients": "3500",
      "price": "₹399",
    },
    {
      "title": "Post-Surgery Care",
      'image': ImageURL.Allopathicicon,
      "rating": "4.6",
      "patients": "2800",
      "price": "₹599",
    },
    // 👉 Add more items here...
  ];
  final List<Map<String, dynamic>> cardList = [
    {
      'title': 'Post-Surgery Care',
      'image': ImageURL.Allopathicicon,
    },
    {
      'title': 'Physiotherapy',
      'image': ImageURL.Allopathicicon,
    },
    {
      'title': 'ICU Setup at Home',
      'image': ImageURL.Allopathicicon,
    },
    {
      'title': 'Baby & Mother Care',
      'image': ImageURL.Allopathicicon,
    },
    {
      'title': 'Elderly Care',
      'image': ImageURL.Allopathicicon,
    },
    {
      'title': 'Palliative Care',
      'image': ImageURL.Allopathicicon,
    },
    {
      'title': 'Nursing Care',
      'image': ImageURL.Allopathicicon,
    },
    {
      'title': 'Diabetic Care',
      'image': ImageURL.Allopathicicon,
    },
    {
      'title': 'Cancer Care',
      'image': ImageURL.Allopathicicon,
    },
  ];

  final List<Map<String, dynamic>> cardList1 = [
    {
      'title': 'Book a Test via Call',
      'image': ImageURL.Allopathicicon,
      'badge': '',
    },
    {
      'title': 'Call Doctor for Test',
      'image': ImageURL.Ayurvedaicon,
      'badge': 'Free',
    },
    {
      'title': 'Upload Prescription',
      'image': ImageURL.Homeopathyicon,
      'badge': '',
    },
    {
      'title': 'Upload Prescription',
      'image': ImageURL.Homeopathyicon,
      'badge': '',
    },
  ];


  @override
  void onClose() {
    super.onClose();
  }

  void increment() => count.value++;
}
