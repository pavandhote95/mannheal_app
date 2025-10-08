import 'package:get/get.dart';

import '../controllers/profilequipmentorder_controller.dart';

class ProfilequipmentorderBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProfilequipmentorderController>(
      () => ProfilequipmentorderController(),
    );
  }
}
