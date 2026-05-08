import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_bloc_api_app/core/widgets/custom_text_field.dart';
import 'package:flutter_bloc_api_app/features/auth/bloc/auth_bloc.dart';
import 'package:flutter_bloc_api_app/features/auth/bloc/auth_event.dart';
import 'package:flutter_bloc_api_app/features/auth/bloc/auth_state.dart';

import '../../../../app/app_routes.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/utils/validations.dart';
import '../../../../core/utils/dialog_utils.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();

  void sendOtp() {
    if (_formKey.currentState!.validate()) {
      context.read<AuthBloc>().add(
            ForgotPasswordRequested(
              email: emailController.text.trim(),
            ),
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Forgot Password'),
      ),
      body: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state.action == AuthAction.forgotPassword &&
              state.status == AuthStatus.failure) {
            DialogUtils.showErrorDialog(context, message: state.message);
          }

          if (state.action == AuthAction.forgotPassword &&
              state.status == AuthStatus.success) {
            DialogUtils.showSuccessDialog(
              context,
              message: state.message,
              onDismiss: () {
                Navigator.pushNamed(
                  context,
                  AppRoutes.forgotVerifyOtp,
                  arguments: emailController.text.trim(),
                );
              },
            );
          }
        },
        builder: (context, state) {
          final isLoading = state.action == AuthAction.forgotPassword &&
              state.status == AuthStatus.loading;

          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                CustomTextField(
                  controller: emailController,
                  label: 'Email',
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 20),
                CustomButton(
                  text: 'Send OTP',
                  isLoading: isLoading,
                  onPressed: sendOtp,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}