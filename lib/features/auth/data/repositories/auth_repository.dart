import '../../../../core/storage/local_storage.dart';
import '../models/auth_response_model.dart';
import '../services/auth_api_service.dart';

class AuthRepository {
  final AuthApiService apiService;
  final LocalStorage localStorage;

  AuthRepository({
    required this.apiService,
    required this.localStorage,
  });

  Future<AuthResponseModel> login({
    required String email,
    required String password,
  }) async {
    final json = await apiService.login(email: email, password: password);
    final result = AuthResponseModel.fromJson(json);

    if (result.status && result.token != null) {
      await localStorage.saveToken(result.token!);
    }

    return result;
  }

  Future<AuthResponseModel> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final json = await apiService.register(
      name: name,
      email: email,
      password: password,
    );
    final result = AuthResponseModel.fromJson(json);

    if (result.status && result.token != null) {
      await localStorage.saveToken(result.token!);
    }

    return result;
  }

  Future<AuthResponseModel> verifyOtp({
    required String email,
    required String otp,
  }) async {
    final json = await apiService.verifyOtp(email: email, otp: otp);
    final result = AuthResponseModel.fromJson(json);

    if (result.status && result.token != null) {
      await localStorage.saveToken(result.token!);
    }

    return result;
  }

  Future<AuthResponseModel> forgotPassword({
    required String email,
  }) async {
    final json = await apiService.forgotPassword(email: email);
    return AuthResponseModel.fromJson(json);
  }

  Future<AuthResponseModel> forgotVerifyOtp({
    required String email,
    required String otp,
  }) async {
    final json = await apiService.forgotVerifyOtp(email: email, otp: otp);
    return AuthResponseModel.fromJson(json);
  }

  Future<AuthResponseModel> resetPassword({
    required String email,
    required String otp,
    required String password,
  }) async {
    final json = await apiService.resetPassword(
      email: email,
      otp: otp,
      password: password,
    );

    return AuthResponseModel.fromJson(json);
  }

  Future<void> logout() async {
    await localStorage.clearToken();
  }

  Future<bool> isLoggedIn() async {
    return await localStorage.hasToken();
  }
}