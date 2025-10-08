import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import '../controllers/splash_controller.dart';

class SplashBinding extends Bindings {
  @override
  void dependencies() {
    debugPrint("SplashBinding Called");
    Get.lazyPut<SplashController>(() => SplashController());
  }
}
