import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ReusableTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final TextStyle? hintStyle;

  final bool isPassword;
  final TextAlign textAlign;
  final FormFieldValidator<String>? validator;
  final String prefixText;
  final TextStyle? prefixStyle;
  final ValueChanged<String>? onChanged;
  final TextInputType keyboardType;

  const ReusableTextField({
    super.key,
    required this.controller,
    this.hintText = '',
    this.prefixText = '',
    this.prefixStyle,
    this.isPassword = false,
    this.textAlign = TextAlign.start,
    this.validator,
    this.onChanged,
    this.keyboardType = TextInputType.text,
    this.hintStyle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 36.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: const Color(0xFFE8E8E8), width: 1),
      ),
      child: TextFormField(
        onChanged: onChanged,
        keyboardType: keyboardType,
        controller: controller,
        obscureText: isPassword,
        textAlign: textAlign,
        validator: validator,
        decoration: InputDecoration(
          prefixText: prefixText,
          prefixStyle: prefixStyle,
          hintText: hintText,
          hintStyle: hintStyle,
          border: InputBorder.none,
          contentPadding: EdgeInsets.only(bottom: 8.h, left: 8.w, right: 8.w),
        ),
      ),
    );
  }
}
