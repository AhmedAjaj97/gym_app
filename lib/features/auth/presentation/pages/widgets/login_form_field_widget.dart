import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gym_app/core/utils/widgets/reusable_text_field.dart';

import '../../../../../core/theme/app_text_styles.dart';

class LoginFormFieldsWidget extends StatelessWidget {
  final TextEditingController phoneController;
  final TextEditingController passwordController;

  const LoginFormFieldsWidget({
    super.key,
    required this.phoneController,
    required this.passwordController,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(" رقم الهاتف", style: AppTextStyles.textBlack12),
        SizedBox(height: 8.h),
        ReusableTextField(
          controller: phoneController,
          hintText: '925558899',
          hintStyle: AppTextStyles.textGrey14,
          textAlign: TextAlign.end,
          keyboardType: TextInputType.phone,
          prefixText: "+218",
          prefixStyle: AppTextStyles.textBlue16,
          isPassword: false,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'الرجاء إدخال رقم الهاتف';
            }
            final regex = RegExp(r'^(9[1-4]\d{6})$');
            if (!regex.hasMatch(value)) {
              return 'من فضلك ادخل رقم هاتف صحيح';
            }
            return null;
          },
        ),
        SizedBox(height: 20.h),

        Text("كلمة المرور", style: AppTextStyles.textBlack12),
        SizedBox(height: 8.h),
        ReusableTextField(
          controller: passwordController,
          hintText: '********',
          hintStyle: AppTextStyles.textGrey14,
          textAlign: TextAlign.end,
          keyboardType: TextInputType.visiblePassword,
          isPassword: true,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'الرجاء إدخال كلمة المرور';
            }
            return null;
          },
        ),
      ],
    );
  }
}
