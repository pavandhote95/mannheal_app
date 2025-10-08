import 'package:get/get.dart';

import '../controllers/profilequipmentorderdetalis_controller.dart';

class ProfilequipmentorderdetalisBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProfilequipmentorderdetalisController>(
      () => ProfilequipmentorderdetalisController(),
    );
  }
}
