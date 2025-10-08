import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:permission_handler/permission_handler.dart';
import '../../../routes/app_pages.dart';

class SplashController extends GetxController {
  @override
  void onInit() {
    super.onInit();
  }

  /// This is called from SplashView after animations
  Future<void> navigateToNextScreen() async {
    await _requestPermissions();

    final box = GetStorage();
    final String? token = box.read('token');
    print('User Token: $token');

    if (token != null && token.isNotEmpty) {
      Get.offAllNamed(Routes.BOTTOMBAR);
    } else {
      Get.offAllNamed(Routes.LOGIN);
    }
  }

  /// Ask for required permissions
  Future<void> _requestPermissions() async {
    Map<Permission, PermissionStatus> statuses = await [
      Permission.camera,
      Permission.locationWhenInUse,
      Permission.storage,
      Permission.notification,
    ].request();

    statuses.forEach((permission, status) {
      print("Permission: $permission => Status: $status");
    });

    // Optional: Handle denial
    if (statuses.values.any((status) => status.isDenied)) {
      // Show warning/toast/snackbar or re-request
      print("Some permissions were denied.");
    }
  }
}
