import 'package:get/get.dart';

import '../controllers/alternativeproductspage_controller.dart';


class AlternativeproductspageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AlternativeproductspageController>(
      () => AlternativeproductspageController(),
    );
  }
}
