import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'routes/app_pages.dart';

void main() async {
  // Get.put(BottombarController() );
  // WidgetsFlutterBinding.ensureInitialized();
  // await GetStorage.init(); // ✅ THIS IS REQUIRED
  runApp(
    GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Application",
      initialRoute: AppPages.INITIAL,
      getPages: AppPages.routes,
    ),
  );
}
