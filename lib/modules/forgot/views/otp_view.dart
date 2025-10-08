import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import '../../../constants/AppTextStyle.dart';
import '../../../constants/Colors.dart';
import '../../../constants/ImageURL.dart';
import '../../../customfaction/CustomButton.dart';
import '../../../routes/app_pages.dart';
import '../controllers/otp_controller.dart';

  class OtpView extends StatelessWidget {
  final OtpController controller = Get.put(OtpController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColors.themedark, AppColors.white],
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
                mainAxisAlignment: MainAxisAlignment.center,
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
                  style: AppTextStyle.Medium(fontSize: 25, color: AppColors.white),
                  textAlign: TextAlign.center),
              const SizedBox(height: 50),
              Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 2,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text('Verify OTP',
                          style: AppTextStyle.Bold(
                              color: AppColors.themedark, fontSize: 20)),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Enter the 6-digit OTP sent to your Phone.',
                      style: AppTextStyle.regular(
                          color: AppColors.black, fontSize: 13),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 20),
                    PinCodeTextField(
                      appContext: context,
                      length: 6,
                      onChanged: (value) => controller.otp.value = value,
                      keyboardType: TextInputType.number,
                      animationType: AnimationType.fade,
                      pinTheme: PinTheme(
                        shape: PinCodeFieldShape.box,
                        borderRadius: BorderRadius.circular(8),
                        fieldHeight: 50,
                        fieldWidth: 40,
                        activeColor: AppColors.themedark,
                        selectedColor: AppColors.greenDark,
                        inactiveColor: AppColors.greyLight,
                      ),
                    ),
                    const SizedBox(height: 20),
                    CustomButton(
                      text: 'Verify & Proceed',
                      fontSize: 20,
                      onTap: () => controller.verifyOtp(),
                      backgroundColor: AppColors.themedark,
                      textColor: AppColors.white,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 15),
              Center(
                child: Obx(() {
                  if (controller.secondsRemaining.value > 0) {
                    return Text(
                      "Resend OTP in ${controller.secondsRemaining.value}s",
                      style: AppTextStyle.regular(
                          color: AppColors.black, fontSize: 15),
                    );
                  } else {
                    return TextButton(
                      onPressed: () => controller.resendOtp(),
                      child: Text(
                        "Didn't receive OTP? Resend",
                        style: AppTextStyle.Bold(
                            color: AppColors.themedark, fontSize: 13),
                      ),
                    );
                  }
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
