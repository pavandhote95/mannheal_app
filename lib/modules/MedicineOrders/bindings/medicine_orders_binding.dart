import 'package:get/get.dart';

import '../controllers/medicine_orders_controller.dart';

class MedicineOrdersBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MedicineOrdersController>(
      () => MedicineOrdersController(),
    );
  }
}
