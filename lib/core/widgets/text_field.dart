import 'package:flutter/material.dart';
import 'package:todo/core/resources/manager_colors.dart';
import 'package:todo/core/resources/manager_radius.dart';

class MainTextField extends StatelessWidget {
  final TextEditingController controller;
  final String? hint;
  final String? label;
  final int? maxLines;
  final bool obscureText;
  final TextInputType? keyboardType;
  final Widget? prefixIcon;
  final Widget? suffixIcon;

  const MainTextField({
    super.key,
    required this.controller,
    this.hint,
    this.label,
    this.maxLines,
    this.obscureText = false,
    this.keyboardType,
    this.prefixIcon,
    this.suffixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      maxLines: obscureText ? 1 : maxLines,
      obscureText: obscureText,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: prefixIcon,
        suffixIcon: suffixIcon,
        filled: true,
        fillColor: ManagerColors.surfaceColor,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(ManagerRadius.r1),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(ManagerRadius.r1),
          borderSide: const BorderSide(color: ManagerColors.borderColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(ManagerRadius.r1),
          borderSide: const BorderSide(color: ManagerColors.primaryColor),
        ),
      ),
    );
  }
}
