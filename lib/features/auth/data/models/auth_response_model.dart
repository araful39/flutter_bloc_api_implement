class AuthResponseModel {
  final bool status;
  final String message;
  final String? token;
  final Map<String, dynamic>? data;

  AuthResponseModel({
    required this.status,
    required this.message,
    this.token,
    this.data,
  });

  factory AuthResponseModel.fromJson(Map<String, dynamic> json) {
    return AuthResponseModel(
      status: json['status'] == true,
      message: json['message']?.toString() ?? '',
      token: json['token']?.toString() ?? json['data']?['token']?.toString(),
      data: json['data'] is Map<String, dynamic> ? json['data'] : null,
    );
  }
}