import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../core/bloc/network_bloc.dart';
import '../features/auth/bloc/auth_bloc.dart';
import '../features/auth/bloc/auth_event.dart';
import '../features/auth/presentation/screen/splash_screen.dart';
import '../features/auth/presentation/screen/forgot_password_screen.dart';
import '../features/auth/presentation/screen/foget_verify_otp.dart';
import '../features/auth/presentation/screen/login_screen.dart';
import '../features/auth/presentation/screen/register_screen.dart';
import '../features/auth/presentation/screen/verify_otp_screen.dart';
import '../features/auth/presentation/screen/new_password_screen.dart';
import '../features/home/presentation/home_screen.dart';
import '../injection_container.dart';
import 'app_routes.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  Route<dynamic> _onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());

      case AppRoutes.login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());

      case AppRoutes.register:
        return MaterialPageRoute(builder: (_) => const RegisterScreen());

      case AppRoutes.verifyOtp:
        final email = settings.arguments as String;
        return MaterialPageRoute(
          builder: (_) => VerifyOtpScreen(email: email),
        );

      case AppRoutes.forgotPassword:
        return MaterialPageRoute(builder: (_) => const ForgotPasswordScreen());

      case AppRoutes.forgotVerifyOtp:
        final email = settings.arguments as String;
        return MaterialPageRoute(
          builder: (_) => ForgotVerifyOtpScreen(email: email),
        );

      case AppRoutes.newPassword:
        final args = settings.arguments as Map<String, dynamic>;
        return MaterialPageRoute(
          builder: (_) => NewPasswordScreen(
            email: args['email'],
            otp: args['otp'],
          ),
        );

      case AppRoutes.home:
        return MaterialPageRoute(builder: (_) => const HomeScreen());

      default:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
    }
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthBloc>(
          create: (_) => sl<AuthBloc>()..add(const AuthCheckRequested()),
        ),
        BlocProvider<NetworkBloc>(
          create: (_) => sl<NetworkBloc>()..add(NetworkObserve()),
        ),
      ],
      child: ScreenUtilInit(
        designSize: const Size(375, 812),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, child) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            initialRoute: AppRoutes.splash,
            onGenerateRoute: _onGenerateRoute,
            builder: (context, child) {
              return BlocListener<NetworkBloc, NetworkState>(
                listener: (context, state) {
                  if (state is NetworkFailure) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('No internet connection'),
                        backgroundColor: Colors.red,
                        duration: Duration(days: 1),
                      ),
                    );
                  } else if (state is NetworkSuccess) {
                    ScaffoldMessenger.of(context).hideCurrentSnackBar();
                  }
                },
                child: child!,
              );
            },
          );
        },
      ),
    );
  }
}