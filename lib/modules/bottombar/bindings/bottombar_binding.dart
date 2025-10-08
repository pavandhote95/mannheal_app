import 'package:get/get.dart';

import '../../../../modules/bottombar/controllers/bottombar_controller.dart';

class BottombarBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BottombarController>(
      () => BottombarController(),
    );
  }
}
