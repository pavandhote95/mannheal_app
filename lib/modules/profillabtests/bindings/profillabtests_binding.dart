import 'package:get/get.dart';

import '../controllers/profillabtests_controller.dart';


class ProfillabtestsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LabTestsController>(
      () => LabTestsController(),
    );
  }
}
