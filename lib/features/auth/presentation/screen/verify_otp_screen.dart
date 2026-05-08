import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_bloc_api_app/features/auth/bloc/auth_bloc.dart';
import 'package:flutter_bloc_api_app/features/auth/bloc/auth_event.dart';
import 'package:flutter_bloc_api_app/features/auth/bloc/auth_state.dart';

import '../../../../app/app_routes.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_text_field.dart';


import '../../../../core/utils/validations.dart';

import '../../../../core/utils/dialog_utils.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widget/auth_header.dart';

class VerifyOtpScreen extends StatefulWidget {
  final String email;

  const VerifyOtpScreen({
    super.key,
    required this.email,
  });

  @override
  State<VerifyOtpScreen> createState() => _VerifyOtpScreenState();
}

class _VerifyOtpScreenState extends State<VerifyOtpScreen> {
  final _formKey = GlobalKey<FormState>();
  final otpController = TextEditingController();

  void verifyOtp() {
    if (_formKey.currentState!.validate()) {
      context.read<AuthBloc>().add(
            VerifyOtpRequested(
              email: widget.email,
              otp: otpController.text.trim(),
            ),
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Verify OTP',
          style: TextStyle(fontSize: 18.sp),
        ),
      ),
      body: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state.action == AuthAction.verifyOtp &&
              state.status == AuthStatus.failure) {
            DialogUtils.showErrorDialog(context, message: state.message);
          }

          if (state.action == AuthAction.verifyOtp &&
              state.status == AuthStatus.success) {
            DialogUtils.showSuccessDialog(
              context,
              message: state.message,
              onDismiss: () {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  AppRoutes.login,
                  (route) => false,
                );
              },
            );
          }
        },
        builder: (context, state) {
          final isLoading = state.action == AuthAction.verifyOtp &&
              state.status == AuthStatus.loading;

          return SingleChildScrollView(
            padding: EdgeInsets.all(16.w),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  SizedBox(height: 20.h),
                  AuthHeader(
                    title: 'Verification',
                    subtitle: 'Enter the OTP sent to ${widget.email}',
                  ),
                  SizedBox(height: 40.h),
                  CustomTextField(
                    controller: otpController,
                    label: 'OTP',
                    keyboardType: TextInputType.number,
                    validator: Validations.validateOtp,
                  ),
                  SizedBox(height: 20.h),
                  CustomButton(
                    text: 'Verify OTP',
                    isLoading: isLoading,
                    onPressed: verifyOtp,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}