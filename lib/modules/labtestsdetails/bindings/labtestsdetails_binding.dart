import 'package:get/get.dart';

import '../controllers/labtestsdetails_controller.dart';

class LabtestsdetailsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LabtestsdetailsController>(
      () => LabtestsdetailsController(),
    );
  }
}
