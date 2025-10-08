import 'package:get/get.dart';

import '../controllers/HomeCare_controller.dart';

class HomeCareBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeCareController>(
      () => HomeCareController(),
    );
  }
}
