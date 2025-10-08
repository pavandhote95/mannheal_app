import 'package:get/get.dart';

import '../controllers/top_categories_home_controller.dart';

class TopCategoriesHomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TopCategoriesHomeController>(
      () => TopCategoriesHomeController(),
    );
  }
}
