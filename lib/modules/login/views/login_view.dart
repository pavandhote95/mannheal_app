import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mannheal/modules/forgot/views/forgot_view.dart';

import '../../../../constants/AppTextStyle.dart';
import '../../../../constants/Colors.dart';
import '../../../../customfaction/CustomButton.dart';
import '../../../../routes/app_pages.dart';
import '../../../constants/ImageURL.dart';
import '../controllers/login_controller.dart';

class LoginView extends GetView<LoginController> {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    double imageSize = screenWidth * 0.15;
    double titleFontSize = screenWidth * 0.06;
    double subtitleFontSize = screenWidth * 0.05;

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
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.asset(
                    ImageURL.logo2, // or ImageURL.logo2
                    width: imageSize,
                    height: imageSize,
                  ),
                  SizedBox(width: screenWidth * 0.03),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'MannHeal',
                          style: TextStyle(
                            fontSize: titleFontSize,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(height: screenHeight * 0.005),
                        Text(
                          'Caring for your health',
                          style: TextStyle(
                            fontSize: subtitleFontSize,
                            fontWeight: FontWeight.w500,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              // SizedBox(
              //   height: 35,
              //   child: Text(
              //     'MannHeal',
              //     style: AppTextStyle.Bold(
              //       fontSize: 30,
              //       color: AppColors.white,
              //     ),
              //   ),
              // ),
              // Text(
              //   'Caring for your health',
              //   style: AppTextStyle.Medium(
              //     fontSize: 25,
              //     color: AppColors.white,
              //   ),
              // ),
              const SizedBox(height: 50),
              Container(
                height: 350,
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
                      child: Text(
                        'Login to your account',
                        style: AppTextStyle.Bold(color: AppColors.themedark),
                      ),
                    ),
                    // Phone field (No validation)
               // Phone field
TextField(
  controller: TextEditingController(text: controller.phoneNumber.value),
  focusNode: controller.phoneFocusNode,
  onChanged: (value) => controller.phoneNumber.value = value,
  keyboardType: TextInputType.phone,
  style: AppTextStyle.extraBold(
    color: AppColors.black,
    fontSize: 15,
  ),
  decoration: InputDecoration(
    hintText: 'Phone Number',
    prefixIcon: const Icon(Icons.phone, color: AppColors.themedark),
    filled: true,
    fillColor: AppColors.greenDark.withOpacity(0.1),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
    ),
  ),
),

// Password field
TextField(
  controller: TextEditingController(text: controller.password.value),
  focusNode: controller.passwordFocusNode,
  onChanged: (value) => controller.password.value = value,
  obscureText: true,
  style: AppTextStyle.extraBold(
    color: AppColors.black,
    fontSize: 15,
  ),
  decoration: InputDecoration(
    hintText: 'Password',
    prefixIcon: const Icon(Icons.lock_outline, color: AppColors.themedark),
    filled: true,
    fillColor: AppColors.greenDark.withOpacity(0.1),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
    ),
  ),
),

                   
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () {
                          Get.to(() => ForgotView());
                        },
                        child: Text(
                          'Forgot Password?',
                          style: AppTextStyle.Medium(
                            color: AppColors.themelight,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ),
                  CustomButton(
  text: 'Login',
  fontSize: 23,
  onTap: () {
    controller.login(); // ✅ ab ye sirf navigate karega, toast nahi dikhayega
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
                  Text(
                    "Don't have an account?",
                    style: AppTextStyle.Medium(
                      color: AppColors.black,
                      fontSize: 13,
                    ),
                  ),
                  TextButton(
                    onPressed: () => Get.toNamed(Routes.SIGNUP),
                    child: Text(
                      'Sign Up',
                      style: AppTextStyle.Bold(
                        color: AppColors.black,
                        fontSize: 13,
                      ),
                    ),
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
