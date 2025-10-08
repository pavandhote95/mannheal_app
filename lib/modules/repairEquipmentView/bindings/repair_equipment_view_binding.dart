import 'package:get/get.dart';

import '../controllers/repair_equipment_view_controller.dart';

class RepairEquipmentViewBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RepairEquipmentViewController>(
      () => RepairEquipmentViewController(),
    );
  }
}
