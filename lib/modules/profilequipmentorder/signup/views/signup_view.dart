import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../constants/AppTextStyle.dart';
import '../../../../constants/Colors.dart';
import '../../../../customfaction/CustomButton.dart';
import '../../../../routes/app_pages.dart';
import '../controllers/signup_controller.dart';

class SignupView extends GetView<SignupController> {
  const SignupView({super.key});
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
              const SizedBox(height: 50),
              SizedBox(
                  height: 35,
                  child: Text('MannHeal',
                      style: AppTextStyle.Bold(
                          fontSize: 30, color: AppColors.white))),
              Text('Caring for your health',
                  style: AppTextStyle.Medium(
                      fontSize: 25, color: AppColors.white)),
              const SizedBox(height: 50),
              Container(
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
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text('Create your account',
                          style: AppTextStyle.Bold(color: AppColors.themedark)),
                    ),
                    const SizedBox(height: 20),
                    _buildTextField(
                      hint: "Full Name",
                      icon: Icons.person_outline,
                    ),
                    const SizedBox(height: 16),
                    _buildTextField(
                      hint: "Email Address",
                      icon: Icons.email_outlined,
                    ),
                    const SizedBox(height: 16),
                    _buildTextField(
                      hint: "Phone Number",
                      icon: Icons.phone,
                    ),
                    const SizedBox(height: 16),
                    _buildTextField(
                      hint: "Password",
                      icon: Icons.lock_outline,
                      obscure: true,
                    ),
                    const SizedBox(height: 16),
                    _buildTextField(
                      hint: "Confirm Password",
                      icon: Icons.lock_outline,
                      obscure: true,
                    ),
                    const SizedBox(height: 20),

                    CustomButton(
                      text: 'Sign Up',                      fontSize: 23,

                      onTap: () {
                        // Get.toNamed(Routes.BOTTOMBAR);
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
                  Text("Already have an account?",
                      style: AppTextStyle.Medium(fontSize: 13)),
                  TextButton(
                    onPressed: () =>  Get.offAndToNamed(Routes.LOGIN),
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

  Widget _buildTextField({
    required String hint,
    required IconData icon,
    bool obscure = false,
  }) {
    return TextFormField(
      obscureText: obscure,
      style: AppTextStyle.extraBold(color: AppColors.black, fontSize: 15),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: AppTextStyle.Bold(
            color: AppColors.grey, fontSize: 15),
        prefixIcon: Icon(icon, color: AppColors.themedark), // ✅ fix here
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
          borderSide: BorderSide(color: Colors.redAccent),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide:
          BorderSide(color: Colors.redAccent, width: 1.5),
        ),
      ),
    );
  }

}
