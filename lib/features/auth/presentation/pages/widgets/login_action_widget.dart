import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gym_app/core/theme/app_color.dart';
import 'package:gym_app/core/utils/widgets/reusable_button.dart';

class LoginActionsWidget extends StatelessWidget {
  const LoginActionsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ReusableButton(onPressed: () {}, text: "تسجيل الدخول"),
        SizedBox(height: 20.h),
        ReusableButton(
          onPressed: () {},
          text: "إنشاء حساب",
          backgroundColor: Colors.white,
          textColor: AppColor.black,
        ),
      ],
    );
  }
}
