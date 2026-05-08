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

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  void register() {
    if (_formKey.currentState!.validate()) {
      context.read<AuthBloc>().add(
            RegisterRequested(
              name: nameController.text.trim(),
              email: emailController.text.trim(),
              password: passwordController.text.trim(),
            ),
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Register',
          style: TextStyle(fontSize: 18.sp),
        ),
      ),
      body: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state.action == AuthAction.register &&
              state.status == AuthStatus.failure) {
            DialogUtils.showErrorDialog(context, message: state.message);
          }

          if (state.action == AuthAction.register &&
              state.status == AuthStatus.success) {
            DialogUtils.showSuccessDialog(
              context,
              message: state.message,
              onDismiss: () {
                Navigator.pushNamed(
                  context,
                  AppRoutes.verifyOtp,
                  arguments: emailController.text.trim(),
                );
              },
            );
          }
        },
        builder: (context, state) {
          final isLoading = state.action == AuthAction.register &&
              state.status == AuthStatus.loading;

          return SingleChildScrollView(
            padding: EdgeInsets.all(16.w),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  SizedBox(height: 20.h),
                  const AuthHeader(
                    title: 'Create Account',
                    subtitle: 'Sign up to get started',
                  ),
                  SizedBox(height: 40.h),
                  CustomTextField(
                    controller: nameController,
                    label: 'Name',
                    validator: Validations.validateName,
                  ),
                  SizedBox(height: 16.h),
                  CustomTextField(
                    controller: emailController,
                    label: 'Email',
                    keyboardType: TextInputType.emailAddress,
                    validator: Validations.validateEmail,
                  ),
                  SizedBox(height: 16.h),
                  CustomTextField(
                    controller: passwordController,
                    label: 'Password',
                    obscureText: true,
                    validator: Validations.validatePassword,
                  ),
                  SizedBox(height: 20.h),
                  CustomButton(
                    text: 'Register',
                    isLoading: isLoading,
                    onPressed: register,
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