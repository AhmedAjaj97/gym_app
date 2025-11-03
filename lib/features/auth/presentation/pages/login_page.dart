import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gym_app/core/utils/widgets/small_button.dart';
import 'package:gym_app/features/auth/presentation/pages/widgets/forgot_password_widget.dart';
import 'package:gym_app/features/auth/presentation/pages/widgets/login_action_widget.dart';
import 'package:gym_app/features/auth/presentation/pages/widgets/login_form_field_widget.dart';
import 'package:gym_app/features/auth/presentation/pages/widgets/login_header_widget.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();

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

            const LoginHeaderWidget(),

            LoginFormFieldsWidget(
              phoneController: _phoneController,
              passwordController: _passwordController,
            ),

            const ForgotPasswordWidget(),
            SizedBox(height: 45.h),

            const LoginActionsWidget(),

            const Spacer(),
          ],
        ),
      ),
    );
  }
}
