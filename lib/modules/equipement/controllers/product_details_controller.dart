import 'package:flutter/cupertino.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class EquipmentProductDetailsController extends GetxController {
  final PageController pageController = PageController();
  var currentPage = 0.obs;



  final Map<String, dynamic> item = {
    'images': [
      'https://thumbs.dreamstime.com/b/touch-screen-digital-tablet-stethoscope-25299988.jpg',
      'https://thumbs.dreamstime.com/b/touch-screen-digital-tablet-stethoscope-25299988.jpg',
      'https://thumbs.dreamstime.com/b/touch-screen-digital-tablet-stethoscope-25299988.jpg',
    ],
    'title': 'RCSP MicroBrown Stethoscope - Black',
    'price': 538,
    'originalPrice': 1499,
    'discountPercent': '64% Off',
    'gstInfo': 'Exclusive of 12% GST',
    'offerText': 'Get it for ₹484.20 with WELCOME10',
    'coupon': 'GIFT4YOU',
    'gift': 'FREE: 9M Digital Thermometer 🎁',
    'additionalDiscount': '2%',
    'colors': ["Black", "Blue", "Chocolate", "Green", "Grey", "Pink", "Red", "Yellow"],
    'delivery': 'Free Delivery',
    'cancellation': 'Hassle Free\nCancellations',
    'replacement': '7 Day\nReplacement',
    'description':
    'Introducing the RCSP MicroBrown Stethoscope, a compact diagnostic marvel designed for healthcare professionals who prioritize precision in a portable instrument.',

    // New structured fields for features and benefits
    'keyFeatures': [
      'Micro-Sized Portability',
      'Advanced Acoustic Clarity',
      'Comfortable and Lightweight Design',
      'Durable Tubing and Chestpiece',
      'High-Quality Diaphragm for Clear Sounds',
    ],
    'benefits': [
      'Ultimate Portability for On-the-Go Professionals',
      'Exceptional Acoustic Performance',
      'Durable Build for Reliable Performance',
      'Comfort that Supports Long Usage',
      'Precision in Diagnostics',
    ],
  };

  void changePageIndex(int index) {
    currentPage.value = index;
  }

  void incrementQuantity() {
    quantity.value++;
  }

  void decrementQuantity() {
    if (quantity.value > 1) {
      quantity.value--;
    }
  }




  @override
  void onClose() {
    pageController.dispose();

  }

  List<String> get imageList => List<String>.from(item['images']);

  RxInt get currentPageIndex => currentPage;


  var quantity = 1.obs;
  var totalPrice = 0.obs;

  // example price (could come from item['price'])
  int get unitPrice => int.tryParse(item['price'].toString()) ?? 0;

  // This method will update totalPrice based on quantity and unit price
  void calculateTotalPrice() {
    totalPrice.value = unitPrice * quantity.value;
  }

  // On init, calculate initial price
  @override
  void onInit() {
    super.onInit();
    calculateTotalPrice();
  }
}
