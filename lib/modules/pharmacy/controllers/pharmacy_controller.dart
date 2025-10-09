import 'package:get/get.dart';
import '../../../constants/ImageURL.dart';

class PharmacyController extends GetxController {
  final count = 0.obs;

  @override
  void onInit() {
    super.onInit();
  }

  /// Swiper Images
  final List<String> swiperImages = [
    ImageURL.homedoc1,
    ImageURL.homedoc2,
    ImageURL.homedoc3,
  ];

  /// Main Home Grid Cards
  final List<Map<String, dynamic>> cardList = [
    {
        'title': 'Allopathic',
      'image': ImageURL.Allopathicicon,
      'badge': '10% Off',
    },
    {
      'title': 'Ayurveda',
      'image': ImageURL.Ayurvedaicon,
      'badge': 'New',
    },
    {
      'title': 'Homeopathy',
      'image': ImageURL.Homeopathyicon,
      'badge': 'Free',
    },
    {
      'title': 'Cosmetics',
      'image': ImageURL.Allopathicicon,
      'badge': '10% Off',
    },
    {
      'title': 'Baby Care',
      'image': ImageURL.Ayurvedaicon,
      'badge': 'New',
    },
    {
      'title': 'Animal Care',
      'image': ImageURL.Homeopathyicon,
      'badge': 'Free',
    },

  ];

  /// Offer Cards (Horizontal slider with image and text)
  final List<Map<String, dynamic>> offerCards = [
    {
      'image': ImageURL.doctorbooking,
      'text': 'Get 10% OFF\non Medication\nAbove ₹1999',
      'color': 0xFFFFF3E0, // orange.shade100
    },
    {
      'image': ImageURL.doctorbooking,
      'text': 'Free Doctor\nConsultation\nwith Orders',
      'color': 0xFFE8F5E9, // green.shade100
    },
    {
      'image': ImageURL.doctorbooking,
      'text': 'Buy 1 Get 1\nFree on Select\nHealth Products',
      'color': 0xFFE3F2FD, // blue.shade100
    },
    {
      'image': ImageURL.doctorbooking,
      'text': 'Flat ₹500 OFF\non Orders Above\n₹5000',
      'color': 0xFFFFEBEE, // red.shade100
    },
    {
      'image': ImageURL.doctorbooking,
      'text': 'Get Free\nHome Delivery\non ₹1000+',
      'color': 0xFFFFF9C4, // yellow.shade100
    },
    {
      'image': ImageURL.doctorbooking,
      'text': 'Exclusive\nWellness Packs\nat 20% OFF',
      'color': 0xFFD1C4E9, // purple.shade100
    },
  ];

  /// Essentials Cards (horizontal scroll)
  final List<Map<String, dynamic>> essentialsCards = [
    {
      'image': ImageURL.doctorbooking,
      'title': 'Offer Zone',
      'color': 0xFFE3F2FD, // Light Blue
    },
    {
      'image': ImageURL.doctorbooking,
      'title': 'Skin Care',
      'color': 0xFFFFF3E0, // Light Orange
    },
    {
      'image': ImageURL.doctorbooking,
      'title': 'Hair Care',
      'color': 0xFFE8F5E9, // Light Green
    },
    {
      'image': ImageURL.doctorbooking,
      'title': 'Sexual Wellness',
      'color': 0xFFFFEBEE, // Light Red
    },
    {
      'image': ImageURL.doctorbooking,
      'title': 'Pain Relief',
      'color': 0xFFD1C4E9, // Light Purple
    },
  ];
 final List<Map<String, String>> bestSellingProducts = [
    {"name": "Dolo 650", "price": "₹30", "image": "💊"},
    {"name": "Crocin Advance", "price": "₹45", "image": "💊"},
    {"name": "Vicks Vaporub", "price": "₹120", "image": "🧴"},
    {"name": "D-Cold Total", "price": "₹95", "image": "💊"},
    {"name": "Betadine", "price": "₹85", "image": "🧴"},
  ];
  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  void increment() => count.value++;
}
