import 'package:get/get.dart';

class EquipmentBuyItemPageController extends GetxController {
  var productCards = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    productCards.assignAll([
      {
        'image': 'https://home-nursing.care/assets/images/2-ventilator-on-rent-jaipur-1.webp',
        'brand': 'MediTech',
        'title': 'Medical Tablet',
        'description': 'Portable touchscreen device for medical use',
        'price': 4999.00,
        'discountPrice': 4499.00,
        'rating': 4.5,
      },
      {
        'image': 'https://home-nursing.care/assets/images/2-ventilator-on-rent-jaipur-1.webp',
        'brand': 'SonoCare',
        'title': 'Ultrasound Machine',
        'description': 'High-quality ultrasound for diagnostics',
        'price': 15999.00,
        'discountPrice': 7999.00,
        'rating': 4.8,
      },
      {
        'image': 'https://home-nursing.care/assets/images/2-ventilator-on-rent-jaipur-1.webp',
        'brand': 'OxyPlus',
        'title': 'Oxygen Concentrator',
        'description': 'Compact oxygen supply for patients',
        'price': 8999.00,
        'discountPrice': 7999.00,
        'rating': 4.2,
      },
    ]);
  }

  void addToCart(int index) {
    Get.snackbar('Added to Cart', '${productCards[index]['title']} has been added.');
  }
}
