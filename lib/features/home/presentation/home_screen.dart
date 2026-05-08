import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_bloc_api_app/app/app_routes.dart';
import 'package:flutter_bloc_api_app/features/auth/bloc/auth_bloc.dart';
import 'package:flutter_bloc_api_app/features/auth/bloc/auth_event.dart';
import 'package:flutter_bloc_api_app/features/auth/bloc/auth_state.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void showMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state.action == AuthAction.logout &&
            state.status == AuthStatus.success) {
          showMessage(context, state.message);

          Navigator.pushNamedAndRemoveUntil(
            context,
            AppRoutes.login,
            (route) => false,
          );
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Home'),
          actions: [
            IconButton(
              onPressed: () {
                context.read<AuthBloc>().add(const LogoutRequested());
              },
              icon: const Icon(Icons.logout),
            ),
          ],
        ),
        body: const Center(
          child: Text(
            'Login Success ✅',
            style: TextStyle(fontSize: 24),
          ),
        ),
      ),
    );
  }
}