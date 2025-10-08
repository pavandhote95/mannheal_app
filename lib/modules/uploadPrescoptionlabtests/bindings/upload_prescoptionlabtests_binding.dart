import 'package:get/get.dart';

import '../controllers/upload_prescoptionlabtests_controller.dart';

class UploadPrescoptionlabtestsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<UploadPrescoptionlabtestsController>(
      () => UploadPrescoptionlabtestsController(),
    );
  }
}
