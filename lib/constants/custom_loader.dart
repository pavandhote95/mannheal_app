import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart'; // Add this import

void showCustomLoader() {
  Get.dialog(
    WillPopScope(
      onWillPop: () async => false,
      child: Center(
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Lottie.asset(
            'assets/lottie/loader.json', // Path to your Lottie file
            width: 100,
            height: 100,
            fit: BoxFit.fill,
            repeat: true,
            animate: true,
          ),
        ),
      ),
    ),
    barrierDismissible: false,
  );
}

void hideCustomLoader() {
  if (Get.isDialogOpen!) Get.back();
}