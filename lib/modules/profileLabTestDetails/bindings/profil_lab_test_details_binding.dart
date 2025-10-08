import 'package:get/get.dart';

import '../controllers/profil_lab_test_details_controller.dart';

class ProfilLabTestDetailsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProfilLabTestDetailsController>(
      () => ProfilLabTestDetailsController(),
    );
  }
}
