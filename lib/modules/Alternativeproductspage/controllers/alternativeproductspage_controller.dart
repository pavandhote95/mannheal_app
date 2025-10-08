import 'package:get/get.dart';
import '../../../constants/ImageURL.dart';

class AlternativeproductspageController extends GetxController {
  var alternativeProducts = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadDummyAlternatives();
  }

  void loadDummyAlternatives() {
    alternativeProducts.value = [
      {
        'id': 1,
        'title': 'Pain Relief Balm - 25g',
        'brand': 'Himalaya',
        'price': 85,
        'image': ImageURL.darbarimage,
      },
      {
        'id': 2,
        'title': 'Pain Relief Balm - 25g',
        'brand': 'Patanjali',
        'price': 75,
        'image': ImageURL.darbarimage,
      },
      {
        'id': 3,
        'title': 'Pain Relief Balm - 25g',
        'brand': 'Baidyanath',
        'price': 90,
        'image': ImageURL.darbarimage,
      },
      {
        'id': 4,
        'title': 'Pain Relief Balm - 25g',
        'brand': 'Dabur',
        'price': 82,
        'image': ImageURL.darbarimage,
      },
    ];
  }
}
