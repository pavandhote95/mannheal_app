import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../constants/Colors.dart';
import '../../constants/AppTextStyle.dart';

enum SnackbarStyle {
  MINIMAL,
  ELEVATED,
  ROUNDED,
  FILLED,
}

void showSuccessSnackbar(String message, {SnackbarStyle style = SnackbarStyle.ELEVATED}) {
  _showStyledSnackbar(
    title: 'Success',
    message: message,
    icon: Icons.check_circle,
    backgroundColor: AppColors.successGreen,
    style: style,
  );
}

void showErrorSnackbar(String message, {SnackbarStyle style = SnackbarStyle.ELEVATED}) {
  _showStyledSnackbar(
    title: 'Error',
    message: message,
    icon: Icons.error,
    backgroundColor: AppColors.errorRed,
    style: style,
  );
}

void showInfoSnackbar(String message, {SnackbarStyle style = SnackbarStyle.ELEVATED}) {
  _showStyledSnackbar(
    title: 'Info',
    message: message,
    icon: Icons.info,
    backgroundColor: AppColors.infoBlue,
    style: style,
  );
}

void showWarningSnackbar(String message, {SnackbarStyle style = SnackbarStyle.ELEVATED}) {
  _showStyledSnackbar(
    title: 'Warning',
    message: message,
    icon: Icons.warning,
    backgroundColor: AppColors.warningOrange,
    style: style,
  );
}

void _showStyledSnackbar({
  required String title,
  required String message,
  required IconData icon,
  required Color backgroundColor,
  SnackbarStyle style = SnackbarStyle.ELEVATED,
}) {
  final styleProps = _getStyleProperties(style);

  Get.snackbar(
    '',
    '', // Empty strings because we're using custom titleText and messageText
    backgroundColor: backgroundColor.withOpacity(styleProps.opacity),
    colorText: AppColors.white,
    snackPosition: SnackPosition.TOP,
    duration: const Duration(seconds: 3),
    margin: styleProps.margin,
    borderRadius: styleProps.borderRadius,
    boxShadows: styleProps.boxShadows,
    animationDuration: const Duration(milliseconds: 300),
    icon: Icon(icon, color: AppColors.white),
    titleText: Text(
      title,
      style: _getTitleStyle(style),
    ),
    messageText: Text(
      message,
      style: _getMessageStyle(style),
    ),
    padding: styleProps.padding,
  );
}

class _SnackbarStyleProperties {
  final double opacity;
  final EdgeInsets margin;
  final double borderRadius;
  final List<BoxShadow>? boxShadows;
  final EdgeInsets padding;

  _SnackbarStyleProperties({
    required this.opacity,
    required this.margin,
    required this.borderRadius,
    this.boxShadows,
    required this.padding,
  });
}

_SnackbarStyleProperties _getStyleProperties(SnackbarStyle style) {
  switch (style) {
    case SnackbarStyle.MINIMAL:
      return _SnackbarStyleProperties(
        opacity: 0.95,
        margin: const EdgeInsets.all(4),
        borderRadius: 4,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      );
    case SnackbarStyle.ELEVATED:
      return _SnackbarStyleProperties(
        opacity: 0.9,
        margin: const EdgeInsets.all(8),
        borderRadius: 8,
        boxShadows: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      );
    case SnackbarStyle.ROUNDED:
      return _SnackbarStyleProperties(
        opacity: 0.9,
        margin: const EdgeInsets.all(8),
        borderRadius: 20,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      );
    case SnackbarStyle.FILLED:
      return _SnackbarStyleProperties(
        opacity: 1.0,
        margin: EdgeInsets.zero,
        borderRadius: 0,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      );
  }
}

TextStyle _getTitleStyle(SnackbarStyle style) {
  switch (style) {
    case SnackbarStyle.MINIMAL:
      return AppTextStyle.semiBold(
        fontSize: 15,
        color: AppColors.white,
      );
    case SnackbarStyle.ELEVATED:
      return AppTextStyle.Bold(
        fontSize: 16,
        color: AppColors.white,
      );
    case SnackbarStyle.ROUNDED:
      return AppTextStyle.Bold(
        fontSize: 17,
        color: AppColors.white,
      );
    case SnackbarStyle.FILLED:
      return AppTextStyle.black(
        fontSize: 16,
        color: AppColors.white,
      );
  }
}

TextStyle _getMessageStyle(SnackbarStyle style) {
  switch (style) {
    case SnackbarStyle.MINIMAL:
      return AppTextStyle.regular(
        fontSize: 13,
        color: AppColors.white,
      );
    case SnackbarStyle.ELEVATED:
      return AppTextStyle.regular(
        fontSize: 14,
        color: AppColors.white,
      );
    case SnackbarStyle.ROUNDED:
      return AppTextStyle.Medium(
        fontSize: 14,
        color: AppColors.white,
      );
    case SnackbarStyle.FILLED:
      return AppTextStyle.regular(
        fontSize: 15,
        color: AppColors.white,
      );
  }
}