import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gym_app/core/theme/app_text_styles.dart';
import 'package:gym_app/core/utils/widgets/reusable_button.dart';
import 'package:gym_app/core/utils/widgets/reusable_text_field.dart';
import 'package:gym_app/core/utils/widgets/small_button.dart';

class ResetPasswordPage extends StatefulWidget {
  const ResetPasswordPage({super.key});

  @override
  State<ResetPasswordPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<ResetPasswordPage> {
  final _formKey = GlobalKey<FormState>();
  final passController = TextEditingController();
  final _repasswordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 30.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            const SmallButton(),
            SizedBox(height: 180.h),
            Text(" كلمة سر جديدة 👋🏻", style: AppTextStyles.text14),
            SizedBox(height: 8.h),
            Text(
              "يرجى إدخال كلمة السر الجديدة لاتمام العملية.",
              style: AppTextStyles.text16,
            ),
            SizedBox(height: 40.h),
            Text("كلمة السر الجديدة", style: AppTextStyles.textBlack12),
            SizedBox(height: 8.h),
            ReusableTextField(
              controller: passController,
              textAlign: TextAlign.end,
              hintText: '******',
              hintStyle: AppTextStyles.textGrey14,
              keyboardType: TextInputType.visiblePassword,
              isPassword: true,
            ),
            SizedBox(height: 20.h),
            Text(
              "اعد ادخال كلمة السر الجديدة",
              style: AppTextStyles.textBlack12,
            ),
            SizedBox(height: 8.h),
            ReusableTextField(
              controller: _repasswordController,
              hintText: '******',
              textAlign: TextAlign.end,
              hintStyle: AppTextStyles.textGrey14,
              keyboardType: TextInputType.visiblePassword,
              isPassword: true,
            ),
            SizedBox(height: 40.h),
            ReusableButton(onPressed: () {}, text: "تأكيد"),
            const Spacer(),
          ],
        ),
      ),
    );
  }
}
