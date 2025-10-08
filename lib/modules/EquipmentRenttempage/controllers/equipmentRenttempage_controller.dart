import 'package:get/get.dart';



// Controller
class EquipmentbuyitempageController extends GetxController {
  var newlyCards = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    // Expanded sample data with brands and ratings
    newlyCards.assignAll([
      {
        'image': 'https://home-nursing.care/assets/images/2-ventilator-on-rent-jaipur-1.webp',
        'brand': 'MediTech',
        'title': 'Medical Tablet',
        'description': 'Portable touchscreen device for medical use',
        'rentalPrice': 299.99,
        'discountRentalPrice': 249.99,
        'rentalPeriod': 'Per Day',
        'rating': 4.5,
      },
      {
        'image': 'https://home-nursing.care/assets/images/2-ventilator-on-rent-jaipur-1.webp',
        'brand': 'SonoCare',
        'title': 'Ultrasound Machine',
        'description': 'High-quality ultrasound for diagnostics',
        'rentalPrice': 499.99,
        'discountRentalPrice': null,
        'rentalPeriod': 'Per Week',
        'rating': 4.8,
      },
      {
        'image': 'https://home-nursing.care/assets/images/2-ventilator-on-rent-jaipur-1.webp',
        'brand': 'OxyPlus',
        'title': 'Oxygen Concentrator',
        'description': 'Compact oxygen supply for patients',
        'rentalPrice': 199.99,
        'discountRentalPrice': 179.99,
        'rentalPeriod': 'Per Day',
        'rating': 4.2,
      },
      {
        'image': 'https://home-nursing.care/assets/images/2-ventilator-on-rent-jaipur-1.webp',
        'brand': 'ComfortCare',
        'title': 'Hospital Bed',
        'description': 'Adjustable bed for patient comfort',
        'rentalPrice': 399.99,
        'discountRentalPrice': 349.99,
        'rentalPeriod': 'Per Week',
        'rating': 4.7,
      },
      {
        'image': 'https://home-nursing.care/assets/images/2-ventilator-on-rent-jaipur-1.webp',
        'brand': 'Mobility',
        'title': 'Wheelchair',
        'description': 'Lightweight mobility aid',
        'rentalPrice': 99.99,
        'discountRentalPrice': 349.99,
        'rentalPeriod': 'Per Day',
        'rating': 4.3,
      },
    ]);
  }

  void addToCart(int index) {
    // Implement rental cart logic
    Get.snackbar('Success', '${newlyCards[index]['title']} added to rental cart');
  }
}