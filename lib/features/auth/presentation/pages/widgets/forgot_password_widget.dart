import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gym_app/core/theme/app_text_styles.dart';

class ForgotPasswordWidget extends StatelessWidget {
  const ForgotPasswordWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 12.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Text("من هنا", style: AppTextStyles.text12),
          SizedBox(width: 8.w),
          Text("هل نسيت كلمة المرور؟", style: AppTextStyles.textBlack12),
        ],
      ),
    );
  }
}
