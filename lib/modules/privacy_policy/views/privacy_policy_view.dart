import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mannheal/constants/HomeCustomAppBar.dart';
import '../../../../constants/AppTextStyle.dart';
import '../../../../constants/Colors.dart';

import '../controllers/privacy_policy_controller.dart';

class PrivacyPolicyView extends GetView<PrivacyPolicyController> {
  const PrivacyPolicyView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.softBackground,
      appBar: SimpleAppBar(title: "Privacy Policy"),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Introduction",
              style: AppTextStyle.semiBold(fontSize: 16, color: AppColors.blurDark),
            ),
            const SizedBox(height: 8),
            Text(
              "We are committed to protecting your personal information and your right to privacy. This Privacy Policy explains how we collect, use, and safeguard your information when you use our app.",
              style: AppTextStyle.regular(fontSize: 14, color: AppColors.black),
            ),
            const SizedBox(height: 20),

            Text(
              "Information We Collect",
              style: AppTextStyle.semiBold(fontSize: 16, color: AppColors.blurDark),
            ),
            const SizedBox(height: 8),
            Text(
              "We collect personal information that you provide to us when registering, using our services, or contacting support. This may include your name, email address, phone number, and payment details.",
              style: AppTextStyle.regular(fontSize: 14, color: AppColors.black),
            ),
            const SizedBox(height: 20),

            Text(
              "How We Use Your Information",
              style: AppTextStyle.semiBold(fontSize: 16, color: AppColors.blurDark),
            ),
            const SizedBox(height: 8),
            Text(
              "We use your information to provide services, improve user experience, process transactions, send updates, and ensure compliance with legal obligations.",
              style: AppTextStyle.regular(fontSize: 14, color: AppColors.black),
            ),
            const SizedBox(height: 20),

            Text(
              "Sharing of Information",
              style: AppTextStyle.semiBold(fontSize: 16, color: AppColors.blurDark),
            ),
            const SizedBox(height: 8),
            Text(
              "We do not share your personal information with third parties, except where required by law or with trusted partners who assist us in providing services.",
              style: AppTextStyle.regular(fontSize: 14, color: AppColors.black),
            ),
            const SizedBox(height: 20),

            Text(
              "Your Privacy Rights",
              style: AppTextStyle.semiBold(fontSize: 16, color: AppColors.blurDark),
            ),
            const SizedBox(height: 8),
            Text(
              "You have the right to access, correct, or delete your personal data. You may also opt-out of receiving marketing communications at any time.",
              style: AppTextStyle.regular(fontSize: 14, color: AppColors.black),
            ),
            const SizedBox(height: 20),

            Text(
              "Contact Us",
              style: AppTextStyle.semiBold(fontSize: 16, color: AppColors.blurDark),
            ),
            const SizedBox(height: 8),
            Text(
              "If you have any questions or concerns about this Privacy Policy, please contact us at support@yourapp.com.",
              style: AppTextStyle.regular(fontSize: 14, color: AppColors.black),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
