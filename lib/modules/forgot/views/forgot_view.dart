import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../constants/AppTextStyle.dart';
import '../../../constants/Colors.dart';
import '../../../constants/ImageURL.dart';
import '../../../customfaction/CustomButton.dart';
import '../../../routes/app_pages.dart';
import '../controllers/forgot_controller.dart';
import 'otp_view.dart';

class ForgotView extends GetView<ForgotController> {
  const ForgotView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppColors.themedark,
              AppColors.white,
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 100),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    height: 40,
                    width: 40,
                    alignment: Alignment.center,
                    child: Image.asset(
                      ImageURL.logo2,
                      fit: BoxFit.contain,
                    ),
                  ),
                  SizedBox(
                    height: 35,
                    child: Text(
                      'MannHeal',
                      style: AppTextStyle.Bold(fontSize: 30, color: AppColors.white),
                    ),
                  ),
                ],
              ),

              Text('Caring for your health',
                  style: AppTextStyle.Medium(
                      fontSize: 25, color: AppColors.white)),
              const SizedBox(height: 50),
              Container(
                height: 280,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 2,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                padding: const EdgeInsets.all(10),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text('Forgot Password?',
                          style:
                          AppTextStyle.Bold(color: AppColors.themedark)),
                    ),
                    Text(
                      'Enter your registered phone number to receive a password reset OTP.',
                      style: AppTextStyle.regular(
                          color: AppColors.black, fontSize: 13),
                      textAlign: TextAlign.center,
                    ),
                    TextFormField(
                      keyboardType: TextInputType.phone,
                      style: AppTextStyle.extraBold(
                          color: AppColors.black, fontSize: 15),
                      decoration: InputDecoration(
                        hintText: 'Phone Number',
                        hintStyle: AppTextStyle.Bold(
                            color: AppColors.black, fontSize: 15),
                        prefixIcon:
                        const Icon(Icons.phone, color: AppColors.themedark),
                        filled: true,
                        fillColor: AppColors.greenDark.withOpacity(0.1),
                        contentPadding: const EdgeInsets.symmetric(
                            vertical: 16, horizontal: 10),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(
                              color: AppColors.greyLight, width: 1.2),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                              color: AppColors.themedark, width: 1.5),
                        ),
                        errorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(color: Colors.redAccent),
                        ),
                        focusedErrorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(
                              color: Colors.redAccent, width: 1.5),
                        ),
                      ),
                    ),
                    CustomButton(
                      text: 'Send Reset OTP',
                      fontSize: 20,
                      onTap: () {
                        Get.to(() =>OtpView());
                      },
                      backgroundColor: AppColors.themedark,
                      textColor: AppColors.white,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Remembered your password?",
                      style: AppTextStyle.Medium(
                          color: AppColors.black, fontSize: 13)),
                  TextButton(
                    onPressed: () => Get.back(), // or Get.toNamed(Routes.LOGIN)
                    child: Text('Login',
                        style: AppTextStyle.Bold(
                            color: AppColors.black, fontSize: 13)),
                  ),
                ],
              ),

            ],
          ),
        ),
      ),
    );
  }
}
