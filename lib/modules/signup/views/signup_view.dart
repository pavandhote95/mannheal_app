import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../constants/AppTextStyle.dart';
import '../../../constants/Colors.dart';
import '../../../constants/CustomTextField.dart';
import '../../../constants/ImageURL.dart';
import '../../../customfaction/CustomButton.dart';
import '../../../routes/app_pages.dart';
import '../controllers/signup_controller.dart';

class SignupView extends GetView<SignupController> {
  const SignupView({super.key});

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
              const SizedBox(height: 50),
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
              const SizedBox(height: 50),
              Container(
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
                padding: const EdgeInsets.all(10),
                child: Column(
                  children: [

                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Create your account',
                        style: AppTextStyle.Bold(color: AppColors.themedark),
                      ),
                    ),
                    const SizedBox(height: 20),
                    CustomTextField(
                      hint: "Full Name",
                      icon: Icons.person_outline,
                      onChanged: (value) => controller.fullName.value = value,
                    ),
                    const SizedBox(height: 16),
                    CustomTextField(
                      hint: "Email Address",
                      icon: Icons.email_outlined,
                      onChanged: (value) => controller.email.value = value,
                    ),
                    const SizedBox(height: 16),
                    CustomTextField(
                      hint: "Phone Number",
                      icon: Icons.phone,                        maxLength: 10,

                      onChanged: (value) => controller.phoneNumber.value = value,
                    ),
                    const SizedBox(height: 16),
                    CustomTextField(
                      hint: "Password",
                      icon: Icons.lock_outline,
                      isPassword: true,
                      onChanged: (value) => controller.password.value = value,
                    ),
                    const SizedBox(height: 16),
                    CustomTextField(
                      hint: "Confirm Password",
                      icon: Icons.lock_outline,
                      isPassword: true,
                      onChanged: (value) =>
                      controller.confirmPassword.value = value,
                    ),
                    const SizedBox(height: 20),
                    CustomButton(
                      text: 'Sign Up',
                      fontSize: 23,
                      onTap: () => controller.signUp(),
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
                    "Already have an account?",
                    style: AppTextStyle.Medium(fontSize: 13),
                  ),
                  TextButton(
                    onPressed: () => Get.offAndToNamed(Routes.LOGIN),
                    child: Text(
                      'Login',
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