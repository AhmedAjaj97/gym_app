import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OtpInputField extends StatelessWidget {
  final String value;
  final int index;
  final Function(String) onChanged;

  const OtpInputField({
    super.key,
    required this.value,
    required this.index,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40.h,
      width: 40.w,
      margin: EdgeInsets.symmetric(horizontal: 2.w),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFE8E8E8), width: 1),
        borderRadius: index == 0
            ? BorderRadius.only(
                topLeft: Radius.circular(4.r),
                bottomLeft: Radius.circular(4.r),
              )
            : index == 5
            ? BorderRadius.only(
                topRight: Radius.circular(4.r),
                bottomRight: Radius.circular(4.r),
              )
            : BorderRadius.zero,
      ),
      child: TextField(
        onChanged: (value) {
          onChanged(value);
          if (value.isNotEmpty && index < 5) FocusScope.of(context).nextFocus();
          if (value.isEmpty && index > 0)
            FocusScope.of(context).previousFocus();
          if (value.length == 1 && index == 5) FocusScope.of(context).unfocus();
        },
        keyboardType: TextInputType.number,
        textAlign: TextAlign.center,
        decoration: const InputDecoration(border: InputBorder.none),
      ),
    );
  }
}
