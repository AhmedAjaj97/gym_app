import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gym_app/core/theme/app_text_styles.dart';

class LoginHeaderWidget extends StatelessWidget {
  const LoginHeaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text("مرحباً مجدداً 👋🏻", style: AppTextStyles.text14),
        SizedBox(height: 8.h),
        Text("يرجى إدخال حسابك لتسجيل الدخول", style: AppTextStyles.text16),
        SizedBox(height: 40.h),
      ],
    );
  }
}
