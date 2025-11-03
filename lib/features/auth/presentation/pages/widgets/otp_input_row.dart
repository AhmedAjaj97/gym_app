import 'package:flutter/material.dart';
import 'otp_input_field.dart';

class OtpInputRow extends StatelessWidget {
  final List<String> otp;
  final Function(int, String) onOtpChanged;

  const OtpInputRow({super.key, required this.otp, required this.onOtpChanged});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(6, (index) {
        return OtpInputField(
          value: otp[index],
          index: index,
          onChanged: (value) => onOtpChanged(index, value),
        );
      }),
    );
  }
}
