import 'package:flutter/material.dart';

class AppColors {
  // Primary Colors
  static const Color primaryColor = Color(0xFF00B894); // Teal Green (Pharmacy theme)
  static const Color secondaryColor = Color(0xFF1ABC9C); // Aqua (Health tone)

  // Text Colors
  static const Color textPrimaryColor = Color(0xFF000000); // Black
  static const Color textSecondaryColor = Color(0xFF4A4A4A); // Dark Gray
  static const Color textHintColor = Color(0xFF9E9E9E); // Light Gray

  static const Color successGreen = Color(0xFF4CAF50);
  static const Color errorRed = Color(0xFFF44336);
  static const Color infoBlue = Color(0xFF2196F3);
  static const Color warningOrange = Color(0xFFFF9800);


  // Background Colors
  static const Color backgroundColor = Color(0xFFF5F5F5); // Light Gray
  static const Color cardBackgroundColor = Color(0xFFFFFFFF); // White
  static const Color homePriceBackgroundColor = Color(0xFF667EE8); // Blue (#667EE8)

  // Container Gradient Colors
  static const Color ContainerGradientColor1 = Color(0xFF81ECEC); // Light Aqua
  static const Color ContainerGradientColor2 = Color(0xFF74B9FF); // Light Blue

  // Accent and Status Colors
  static const Color accentColor = Color(0xFF00ACC1); // Cyan
  static const Color errorColor = Color(0xFFD32F2F); // Red
  static const Color successColor = Color(0xFF43A047); // Green
  static const Color warningColor = Color(0xFFFFA000); // Amber
  static const Color infoColor = Color(0xFF1976D2); // Blue

  // Button Colors
  static const Color buttonPrimaryColor = Color(0xFF00B894); // Teal
  static const Color buttonSecondaryColor = Color(0xFF03DAC5); // Light Teal
  static const Color buttonDisabledColor = Color(0xFFBDBDBD); // Disabled

  // Border and Divider Colors
  static const Color borderColor = Color(0xFFDDDDDD); // Light Border
  static const Color dividerColor = Color(0xFFEEEEEE); // Divider

  // Red Colors
  static const Color redLight = Color(0xFFFFCDD2);
  static const Color redDark = Color(0xFFD32F2F);
  static const Color red = Color(0xFFF44336);

  // Green Colors
  static const Color greenLight = Color(0xFF81C784);
  static const Color greenDark = Color(0xFF388E3C);
  static const Color green = Color(0xFF4CAF50);

  // Logo Theme Colors (custom branding)
  static const Color themelight = Color(0xFF49bcb5);
  static const Color themedark = Color(0xFF055f63);
  static const Color themelight1 = Color(0xFF5fb4ac);

  // Black Color
  static const Color black = Colors.black87;

  // Blue Colors
  static const Color blueLight = Color(0xFF64B5F6);
  static const Color blueDark = Color(0xFF2234A8);
  static const Color blue = Color(0xFF2196F3);

  // Grey Colors
  static const Color greyLight = Color(0xFFBDBDBD);
  static const Color grey = Color(0xFF9E9E9E);

  // Orange Colors
  static const Color orangeLight = Color(0xFFFFE0B2);
  // static const Color orangeDark = Color(0xFFFB8C00);
  static const Color orange = Color(0xFFFF9800);

  // Purple Colors
  static const Color purpleLight = Color(0xFFCE93D8);
  static const Color purpleDark = Color(0xFF9C27B0);
  static const Color purple = Color(0xFF9C27B0);

  // White Colors
  static const Color white = Colors.white;
  static const Color white70 = Colors.white70;
  static const Color white54 = Colors.white54;
  static const Color white30 = Colors.white30;
  static const Color white10 = Colors.white10;

  // Additional Pharmacy Colors
  static const Color pharmacyGreen = Color(0xFF2ECC71); // Success Green
  static const Color pharmacytheme = Color(0xFF033B4C); // Trustworthy Blue
  static const Color blurDark = Color(0xFF033B4C); // Trustworthy Blue
  static const Color softBackground = Color(0xFFF0FFFF); // Soft Cyan White
  static const Color cleanWhite = Color(0xFFFFFFFF); // Pure White
  static const Color labtheme = Color(0xFF212D4C); // Pure White
  static const Color Equipmenttheme = Color(0xFF2E7D5C); // Pure White

  static const Color mustHaveGradientTop = Color(0xFFe0f2f1);   // darker top
  static const Color mustHaveGradientBottom = Color(0xFFf1fdfc);
  static const LinearGradient cardGradient = LinearGradient(
    colors: [cleanWhite, softBackground],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
// Gradient for Bottom Bar

  static const LinearGradient bottomBarGradient = LinearGradient(
    colors: [mustHaveGradientTop, mustHaveGradientBottom],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

}
