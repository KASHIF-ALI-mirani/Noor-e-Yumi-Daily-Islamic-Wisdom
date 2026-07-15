import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// A labeled text field matching the app's rounded-pill input style.
/// Extracted so signup_screen.dart and login_screen.dart don't duplicate
/// ~40 lines of decoration code each.
class AppTextField extends StatelessWidget {
  const AppTextField({
    super.key,
    required this.label,
    required this.controller,
    required this.hint,
    required this.icon,
    this.obscureText = false,
    this.suffixIcon,
    this.keyboardType,
    this.textInputAction,
    this.validator,
    this.autofillHints,
  });

  final String label;
  final TextEditingController controller;
  final String hint;
  final IconData icon;
  final bool obscureText;
  final Widget? suffixIcon;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final String? Function(String?)? validator;
  final Iterable<String>? autofillHints;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Text(label, style: AppTextStyles.fieldLabel),
        ),
        TextFormField(
          controller: controller,
          obscureText: obscureText,
          keyboardType: keyboardType,
          textInputAction: textInputAction,
          validator: validator,
          autofillHints: autofillHints,
          // Prevents autocorrect/suggestions from mangling emails & passwords.
          autocorrect: keyboardType != TextInputType.emailAddress && !obscureText,
          enableSuggestions: !obscureText,
          style: const TextStyle(color: AppColors.textDark),
          decoration: InputDecoration(
            hintText: hint,
            prefixIcon: Icon(icon, color: AppColors.hintGrey, size: 20),
            suffixIcon: suffixIcon,
          ),
        ),
      ],
    );
  }
}