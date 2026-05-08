import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_bloc_api_app/features/auth/bloc/auth_bloc.dart';
import 'package:flutter_bloc_api_app/features/auth/bloc/auth_event.dart';
import 'package:flutter_bloc_api_app/features/auth/bloc/auth_state.dart';

import '../../../../app/app_routes.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_text_field.dart';

class ForgotVerifyOtpScreen extends StatefulWidget {
  final String email;

  const ForgotVerifyOtpScreen({
    super.key,
    required this.email,
  });

  @override
  State<ForgotVerifyOtpScreen> createState() => _ForgotVerifyOtpScreenState();
}

class _ForgotVerifyOtpScreenState extends State<ForgotVerifyOtpScreen> {
  final otpController = TextEditingController();

  void verifyOtp() {
    context.read<AuthBloc>().add(
          ForgotVerifyOtpRequested(
            email: widget.email,
            otp: otpController.text.trim(),
          ),
        );
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Forgot OTP Verify'),
      ),
      body: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state.action == AuthAction.forgotVerifyOtp &&
              state.status == AuthStatus.failure) {
            showMessage(state.message);
          }

          if (state.action == AuthAction.forgotVerifyOtp &&
              state.status == AuthStatus.success) {
            showMessage(state.message);

            Navigator.pushNamed(
              context,
              AppRoutes.newPassword,
              arguments: {
                'email': widget.email,
                'otp': otpController.text.trim(),
              },
            );
          }
        },
        builder: (context, state) {
          final isLoading = state.action == AuthAction.forgotVerifyOtp &&
              state.status == AuthStatus.loading;

          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Text('Email: ${widget.email}'),
                const SizedBox(height: 16),
                CustomTextField(
                  controller: otpController,
                  label: 'OTP',
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 20),
                CustomButton(
                  text: 'Verify OTP',
                  isLoading: isLoading,
                  onPressed: verifyOtp,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}