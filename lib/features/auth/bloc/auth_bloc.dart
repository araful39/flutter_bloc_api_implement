import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_bloc_api_app/features/auth/data/repositories/auth_repository.dart';

import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository repository;

  AuthBloc({required this.repository}) : super(const AuthState()) {
    on<LoginRequested>(_login);
    on<RegisterRequested>(_register);
    on<VerifyOtpRequested>(_verifyOtp);
    on<ForgotPasswordRequested>(_forgotPassword);
    on<ForgotVerifyOtpRequested>(_forgotVerifyOtp);
    on<ResetPasswordRequested>(_resetPassword);
    on<AuthCheckRequested>(_authCheck);
    on<LogoutRequested>(_logout);
  }

  Future<void> _login(
    LoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(
      status: AuthStatus.loading,
      action: AuthAction.login,
      message: '',
    ));

    try {
      final result = await repository.login(
        email: event.email,
        password: event.password,
      );

      if (result.status) {
        emit(state.copyWith(
          status: AuthStatus.success,
          action: AuthAction.login,
          message: result.message,
        ));
      } else {
        emit(state.copyWith(
          status: AuthStatus.failure,
          action: AuthAction.login,
          message: result.message,
        ));
      }
    } catch (e) {
      emit(state.copyWith(
        status: AuthStatus.failure,
        action: AuthAction.login,
        message: e.toString(),
      ));
    }
  }

  Future<void> _register(
    RegisterRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(
      status: AuthStatus.loading,
      action: AuthAction.register,
      message: '',
    ));

    try {
      final result = await repository.register(
        name: event.name,
        email: event.email,
        password: event.password,
      );

      emit(state.copyWith(
        status: result.status ? AuthStatus.success : AuthStatus.failure,
        action: AuthAction.register,
        message: result.message,
      ));
    } catch (e) {
      emit(state.copyWith(
        status: AuthStatus.failure,
        action: AuthAction.register,
        message: e.toString(),
      ));
    }
  }

  Future<void> _verifyOtp(
    VerifyOtpRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(
      status: AuthStatus.loading,
      action: AuthAction.verifyOtp,
      message: '',
    ));

    try {
      final result = await repository.verifyOtp(
        email: event.email,
        otp: event.otp,
      );

      emit(state.copyWith(
        status: result.status ? AuthStatus.success : AuthStatus.failure,
        action: AuthAction.verifyOtp,
        message: result.message,
      ));
    } catch (e) {
      emit(state.copyWith(
        status: AuthStatus.failure,
        action: AuthAction.verifyOtp,
        message: e.toString(),
      ));
    }
  }

  Future<void> _forgotPassword(
    ForgotPasswordRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(
      status: AuthStatus.loading,
      action: AuthAction.forgotPassword,
      message: '',
    ));

    try {
      final result = await repository.forgotPassword(email: event.email);

      emit(state.copyWith(
        status: result.status ? AuthStatus.success : AuthStatus.failure,
        action: AuthAction.forgotPassword,
        message: result.message,
      ));
    } catch (e) {
      emit(state.copyWith(
        status: AuthStatus.failure,
        action: AuthAction.forgotPassword,
        message: e.toString(),
      ));
    }
  }

  Future<void> _forgotVerifyOtp(
    ForgotVerifyOtpRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(
      status: AuthStatus.loading,
      action: AuthAction.forgotVerifyOtp,
      message: '',
    ));

    try {
      final result = await repository.forgotVerifyOtp(
        email: event.email,
        otp: event.otp,
      );

      emit(state.copyWith(
        status: result.status ? AuthStatus.success : AuthStatus.failure,
        action: AuthAction.forgotVerifyOtp,
        message: result.message,
      ));
    } catch (e) {
      emit(state.copyWith(
        status: AuthStatus.failure,
        action: AuthAction.forgotVerifyOtp,
        message: e.toString(),
      ));
    }
  }

  Future<void> _resetPassword(
    ResetPasswordRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(
      status: AuthStatus.loading,
      action: AuthAction.resetPassword,
      message: '',
    ));

    try {
      final result = await repository.resetPassword(
        email: event.email,
        otp: event.otp,
        password: event.password,
      );

      emit(state.copyWith(
        status: result.status ? AuthStatus.success : AuthStatus.failure,
        action: AuthAction.resetPassword,
        message: result.message,
      ));
    } catch (e) {
      emit(state.copyWith(
        status: AuthStatus.failure,
        action: AuthAction.resetPassword,
        message: e.toString(),
      ));
    }
  }

  Future<void> _logout(
    LogoutRequested event,
    Emitter<AuthState> emit,
  ) async {
    await repository.logout();

    emit(state.copyWith(
      status: AuthStatus.success,
      action: AuthAction.logout,
      message: 'Logout successful',
    ));
  }

  Future<void> _authCheck(
    AuthCheckRequested event,
    Emitter<AuthState> emit,
  ) async {
    final isLoggedIn = await repository.isLoggedIn();
    if (isLoggedIn) {
      emit(state.copyWith(
        status: AuthStatus.success,
        action: AuthAction.authCheck,
      ));
    } else {
      emit(state.copyWith(
        status: AuthStatus.failure,
        action: AuthAction.authCheck,
      ));
    }
  }
}