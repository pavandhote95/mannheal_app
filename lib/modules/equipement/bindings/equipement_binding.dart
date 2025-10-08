import 'package:get/get.dart';

import '../controllers/equipement_controller.dart';


class EquipementBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<EquipementController>(
      () => EquipementController(),
    );
  }
}
