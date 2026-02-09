import 'package:evently_test/ui/utils/app_colors.dart';
import 'package:evently_test/ui/utils/app_styles.dart';
import 'package:flutter/material.dart';

class AppTextField extends StatelessWidget {
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final String hint;
  final bool isPasswordField;
  final TextEditingController ? controller;
  final int minLines;
  const AppTextField({super.key,
  this.prefixIcon,
    this.suffixIcon,
    required this.hint,
    this.isPasswordField=false,
    this.controller,
    this.minLines=1,

  });

  @override
  Widget build(BuildContext context) {
    var border=OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: AppColors.whiteGrey)
    );
    return TextField(
controller: controller,
      minLines: minLines,
      maxLines: minLines+1,
      decoration: InputDecoration(

        suffixIcon: suffixIcon,
        prefixIcon: prefixIcon,
        hintText: hint,
        hintStyle: AppStyles.grey14Regular,
        border: border,
        focusedBorder: border,
        enabledBorder: border,
        errorBorder: border,
        focusedErrorBorder: border,
        fillColor: AppColors.white,
        filled: true,
        prefixIconConstraints: BoxConstraints(
          maxWidth: 24,
          maxHeight: 24
        ),
        suffixIconConstraints: BoxConstraints(
          maxHeight: 24,
          maxWidth: 24
        )

      ),
      obscureText: isPasswordField,
    );
  }
}
