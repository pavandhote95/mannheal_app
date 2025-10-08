import 'package:get/get.dart';

import '../controllers/equipmentRenttempage_controller.dart';

class EquipmentbuyitempageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<EquipmentbuyitempageController>(
      () => EquipmentbuyitempageController(),
    );
  }
}
