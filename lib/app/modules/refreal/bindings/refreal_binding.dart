import 'package:get/get.dart';

import '../controllers/refreal_controller.dart';

class RefrealBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RefrealController>(
      () => RefrealController(),
    );
  }
}
