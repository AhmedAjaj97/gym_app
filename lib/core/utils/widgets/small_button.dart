import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gym_app/core/theme/app_text_styles.dart';

class SmallButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final String text;

  const SmallButton({super.key, this.onPressed, this.text = 'دخول كزائر'});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: 84.w,
        height: 32.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(4),
          border: Border.all(color: const Color(0xFFE8E8E8), width: 1),
        ),
        alignment: Alignment.center,
        child: Text(
          text,
          style: AppTextStyles.text12,
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
