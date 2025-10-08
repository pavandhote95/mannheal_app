import 'package:flutter/material.dart';
import '../../../constants/AppTextStyle.dart';
import '../../../constants/Colors.dart';

class CustomTextField extends StatelessWidget {
  final String hint;
  final IconData icon;
  final bool isPassword;
  final ValueChanged<String>? onChanged;
  final TextEditingController? controller;
  final int? maxLength; // ✅ Optional max length
  final FocusNode? focusNode;

  const CustomTextField({
    super.key,
    required this.hint,
    required this.icon,
    this.isPassword = false,
    this.onChanged,
    this.controller,
    this.focusNode,

    this.maxLength, // ✅ Add this
  });

  @override
  Widget build(BuildContext context) {
    final ValueNotifier<bool> obscureText = ValueNotifier<bool>(isPassword);

    return ValueListenableBuilder<bool>(
      valueListenable: obscureText,
      builder: (context, isObscure, child) {
        return TextFormField(
          controller: controller,
          obscureText: isObscure,
          onChanged: onChanged,      focusNode: focusNode,

          maxLength: maxLength, // ✅ Apply max length
          style: AppTextStyle.extraBold(color: AppColors.black, fontSize: 15),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: AppTextStyle.Bold(color: AppColors.grey, fontSize: 15),
            prefixIcon: Icon(icon, color: AppColors.themedark),
            suffixIcon: isPassword
                ? IconButton(
              icon: Icon(
                isObscure ? Icons.visibility_off : Icons.visibility,
                color: AppColors.themedark,
              ),
              onPressed: () => obscureText.value = !obscureText.value,
            )
                : null,
            filled: true,
            fillColor: AppColors.greenDark.withOpacity(0.1),
            contentPadding:
            const EdgeInsets.symmetric(vertical: 16, horizontal: 10),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: AppColors.greyLight, width: 1.2),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: AppColors.themedark, width: 1.5),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Colors.redAccent),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide:
              const BorderSide(color: Colors.redAccent, width: 1.5),
            ),
            counterText: '', // ✅ Optional: Hide default character counter
          ),
        );
      },
    );
  }
}
