import 'dart:async';

import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class OtpController extends GetxController {
  RxString otp = ''.obs;
  RxInt secondsRemaining = 60.obs;
  Timer? _timer;
  late DateTime otpGeneratedAt;

  @override
  void onInit() {
    super.onInit();
    startOtpTimer();
  }

  void startOtpTimer() {
    otpGeneratedAt = DateTime.now();
    secondsRemaining.value = 60;

    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (secondsRemaining.value > 0) {
        secondsRemaining.value--;
      } else {
        timer.cancel();
      }
    });
  }

  bool isOtpExpired() {
    return DateTime.now().isAfter(otpGeneratedAt.add(const Duration(minutes: 1)));
  }

  void resendOtp() {
    print("Resending OTP...");
    startOtpTimer();
  }

  void verifyOtp() {
    if (isOtpExpired()) {
      Get.snackbar("Error", "OTP has expired, please request a new one.");
      return;
    }
    if (otp.value.length < 6) {
      Get.snackbar("Error", "Please enter a valid 6-digit OTP.");
      return;
    }
    print("OTP Verified: ${otp.value}");
    Get.toNamed('/bottomBar');
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }
}

