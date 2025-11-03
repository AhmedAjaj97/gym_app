import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gym_app/core/theme/app_text_styles.dart';
import 'package:gym_app/core/utils/widgets/reusable_button.dart';
import 'package:gym_app/core/utils/widgets/small_button.dart';
import 'package:gym_app/features/auth/presentation/pages/widgets/otp_input_row.dart';

class OtpVerificationPage extends StatefulWidget {
  OtpVerificationPage({super.key});

  @override
  State<OtpVerificationPage> createState() => _OtpVerificationPageState();
}

class _OtpVerificationPageState extends State<OtpVerificationPage> {
  List<String> otp = List.filled(6, '');
  Timer? _timer;
  int _start = 120;

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  void startTimer() {
    _start = 120;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_start == 0) {
        timer.cancel();
      } else {
        setState(() {
          _start--;
        });
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String get timerText {
    final minutes = (_start ~/ 60).toString().padLeft(2, '0');
    final seconds = (_start % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Center(
          child: Container(
            width: double.infinity,
            margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 30.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [SmallButton(text: "رجوع", onPressed: () {})],
                ),
                SizedBox(height: 180.h),
                Text("ادخل رمز التحقق المرسل", style: AppTextStyles.text14),
                SizedBox(height: 9.h),
                Text(
                  "لإتمام عملية تغيير كلمة السر",
                  style: AppTextStyles.text16,
                ),
                SizedBox(height: 40.h),

                OtpInputRow(
                  otp: otp,
                  onOtpChanged: (index, value) {
                    otp[index] = value;
                  },
                ),

                SizedBox(height: 20.h),

                Text(timerText, style: AppTextStyles.textBlue16),
                SizedBox(height: 10.h),

                TextButton(
                  onPressed: _start == 0 ? () => startTimer() : null,
                  child: Text(
                    "اعادة الرسال الرمز",
                    style: AppTextStyles.text14.copyWith(
                      color: _start == 0 ? Colors.black : Colors.grey,
                    ),
                  ),
                ),

                SizedBox(height: 40.h),
                ReusableButton(onPressed: () {}, text: "تاكيد"),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
