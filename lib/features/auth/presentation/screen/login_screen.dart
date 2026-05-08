import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_bloc_api_app/features/auth/bloc/auth_bloc.dart';
import 'package:flutter_bloc_api_app/features/auth/bloc/auth_event.dart';
import 'package:flutter_bloc_api_app/features/auth/bloc/auth_state.dart';
import 'package:flutter_bloc_api_app/features/auth/presentation/widget/auth_header.dart';

import '../../../../app/app_routes.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_text_field.dart';


import '../../../../core/utils/validations.dart';

import '../../../../core/utils/dialog_utils.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  void login() {
    if (_formKey.currentState!.validate()) {
      context.read<AuthBloc>().add(
            LoginRequested(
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
          'Login',
          style: TextStyle(fontSize: 18.sp),
        ),
      ),
      body: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state.action == AuthAction.login &&
              state.status == AuthStatus.failure) {
            DialogUtils.showErrorDialog(context, message: state.message);
          }

          if (state.action == AuthAction.login &&
              state.status == AuthStatus.success) {
            DialogUtils.showSuccessDialog(
              context,
              message: state.message,
              onDismiss: () {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  AppRoutes.home,
                  (route) => false,
                );
              },
            );
          }
        },
        builder: (context, state) {
          final isLoading = state.action == AuthAction.login &&
              state.status == AuthStatus.loading;

          return SingleChildScrollView(
            padding: EdgeInsets.all(16.w),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  SizedBox(height: 40.h),
                  const AuthHeader(
                    title: 'Welcome Back',
                    subtitle: 'Login to your account',
                  ),
                  SizedBox(height: 40.h),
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
                    text: 'Login',
                    isLoading: isLoading,
                    onPressed: login,
                  ),
                  SizedBox(height: 16.h),
                  TextButton(
                    onPressed: () {
                      Navigator.pushNamed(context, AppRoutes.forgotPassword);
                    },
                    child: Text(
                      'Forgot Password?',
                      style: TextStyle(fontSize: 14.sp),
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.pushNamed(context, AppRoutes.register);
                    },
                    child: Text(
                      'Create Account',
                      style: TextStyle(fontSize: 14.sp),
                    ),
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