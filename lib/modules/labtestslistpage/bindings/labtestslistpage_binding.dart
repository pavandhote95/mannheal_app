import 'package:get/get.dart';

import '../controllers/labtestslistpage_controller.dart';


class LabtestslistpageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LabtestslistpageController>(
      () => LabtestslistpageController(),
    );
  }
}
