import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../constants/AppTextStyle.dart';
import '../../../../constants/Colors.dart';
import '../../../../customfaction/CustomButton.dart';
import '../../../../routes/app_pages.dart';
import '../../../forgot/views/forgot_view.dart';
import '../controllers/login_controller.dart';

class LoginView extends GetView<LoginController> {
  const LoginView({super.key});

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
              SizedBox(
                height: 35,
                child: Text(
                  'MannHeal',
                  style: AppTextStyle.Bold(
                    fontSize: 30,
                    color: AppColors.white,
                  ),
                ),
              ),
              Text(
                'Caring for your health',
                style: AppTextStyle.Medium(
                  fontSize: 25,
                  color: AppColors.white,
                ),
              ),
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
                    TextField(
                      keyboardType: TextInputType.phone,
                      style: AppTextStyle.extraBold(
                        color: AppColors.black,
                        fontSize: 15,
                      ),
                      decoration: InputDecoration(
                        hintText: 'Phone Number',
                        hintStyle: AppTextStyle.Bold(
                          color: AppColors.black,
                          fontSize: 15,
                        ),
                        prefixIcon: const Icon(
                          Icons.phone,
                          color: AppColors.themedark,
                        ),
                        filled: true,
                        fillColor: AppColors.greenDark.withOpacity(0.1),
                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 16,
                          horizontal: 10,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(
                            color: AppColors.greyLight,
                            width: 1.2,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                            color: AppColors.themedark,
                            width: 1.5,
                          ),
                        ),
                      ),
                    ),
                    // Password field (No validation)
                    TextField(
                      obscureText: true,
                      style: AppTextStyle.extraBold(
                        color: AppColors.black,
                        fontSize: 15,
                      ),
                      decoration: InputDecoration(
                        hintText: 'Password',
                        hintStyle: AppTextStyle.Bold(
                          color: AppColors.black,
                          fontSize: 15,
                        ),
                        prefixIcon: const Icon(
                          Icons.lock_outline,
                          color: AppColors.themedark,
                        ),
                        filled: true,
                        fillColor: AppColors.greenDark.withOpacity(0.1),
                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 16,
                          horizontal: 10,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(
                            color: AppColors.greyLight,
                            width: 1.2,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                            color: AppColors.themedark,
                            width: 1.5,
                          ),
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
                        Get.toNamed(Routes.BOTTOMBAR);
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
