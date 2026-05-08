import 'package:equatable/equatable.dart';

enum AuthStatus {
  initial,
  loading,
  success,
  failure,
}

enum AuthAction {
  none,
  login,
  register,
  verifyOtp,
  forgotPassword,
  forgotVerifyOtp,
  resetPassword,
  logout,
  authCheck,
}

class AuthState extends Equatable {
  final AuthStatus status;
  final AuthAction action;
  final String message;

  const AuthState({
    this.status = AuthStatus.initial,
    this.action = AuthAction.none,
    this.message = '',
  });

  AuthState copyWith({
    AuthStatus? status,
    AuthAction? action,
    String? message,
  }) {
    return AuthState(
      status: status ?? this.status,
      action: action ?? this.action,
      message: message ?? this.message,
    );
  }

  @override
  List<Object?> get props => [status, action, message];
}