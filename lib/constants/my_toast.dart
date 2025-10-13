import 'package:flutter/material.dart';
import 'package:mannheal/constants/Colors.dart';

class CustomToast {
  static void show(
    BuildContext context, {
    required String message,
    required Color backgroundColor,
    Color textColor = Colors.white,
    bool isTop = false,
  }) {
    if (isTop) {
      _showTopSnackBar(context, message, backgroundColor, textColor);
    } else {
      ScaffoldMessenger.of(context).hideCurrentSnackBar(); // hide previous if any
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Padding(
            padding: const EdgeInsets.symmetric(vertical: 6.0),
            child: Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'MontserratMedium',
                fontWeight: FontWeight.w500,
                fontSize: 13.0,
                color: textColor,
              ),
            ),
          ),
          backgroundColor: backgroundColor,
          behavior: SnackBarBehavior.floating,
          margin: const EdgeInsets.symmetric(horizontal: 60, vertical: 22),
          duration: const Duration(seconds: 2),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      );
    }
  }

  static void _showTopSnackBar(
    BuildContext context,
    String message,
    Color backgroundColor,
    Color textColor,
  ) {
    OverlayState? overlayState = Overlay.of(context);
    OverlayEntry overlayEntry;

    overlayEntry = OverlayEntry(
      builder: (context) => Positioned(
        top: MediaQuery.of(context).padding.top + 10,
        left: 16,
        right: 16,
        child: Material(
          color: Colors.transparent,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: backgroundColor,
              borderRadius: BorderRadius.circular(8),
              boxShadow: [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 6,
                  offset: Offset(0, 3),
                )
              ],
            ),
            child: Text(
              message,
              style: TextStyle(
                fontFamily: 'MontserratMedium',
                fontWeight: FontWeight.w500,
                fontSize: 14.0,
                color: textColor,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ),
    );

    overlayState.insert(overlayEntry);

    Future.delayed(const Duration(seconds: 2), () {
      overlayEntry.remove();
    });
  }

  // ✅ Ready-to-use helper methods
  static void showErrorHome(BuildContext context, String message, {bool isTop = false}) {
    show(
      context,
      message: message,
      backgroundColor: Colors.blueGrey,
      textColor: Colors.white,
      isTop: isTop,
    );
  }

  static void showError(BuildContext context, String message, {bool isTop = false}) {
    show(
      context,
      message: message,
      backgroundColor: Colors.redAccent,
      textColor: Colors.white,
      isTop: isTop,
    );
  }

  static void showSuccessHome(BuildContext context, String message, {bool isTop = false}) {
    show(
      context,
      message: message,
      backgroundColor: Colors.blueGrey,
      textColor: Colors.white,
      isTop: isTop,
    );
  }

  static void showSuccess(BuildContext context, String message, {bool isTop = false}) {
    show(
      context,
      message: message,
      backgroundColor: AppColors.themedark,
      textColor: Colors.white,
      isTop: isTop,
    );
  }
}
