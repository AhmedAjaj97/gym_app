import 'package:flutter/material.dart';
import 'package:gym_app/core/theme/app_color.dart';

class AppTextStyles {
  static const TextStyle text12 = TextStyle(
    fontSize: 12,
    color: AppColor.secondary,
  );

  static const TextStyle textBlack12 = TextStyle(fontSize: 12);

  static const TextStyle text14 = TextStyle(fontSize: 14, color: Colors.black);
  static const TextStyle textGrey14 = TextStyle(
    fontSize: 14,
    color: Color(0xFF71717A),
  );

  static const TextStyle text16 = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
  );
  static const TextStyle textBlue16 = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: AppColor.secondary,
  );
}
