import 'package:get/get.dart';

import '../controllers/khurak_controller.dart';


class KhurakBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<KhurakController>(
      () => KhurakController(),
    );
  }
}
