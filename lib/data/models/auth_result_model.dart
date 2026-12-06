class const AuthResultModel({required final String accessToken, required final String refreshToken}) {
  factory AuthResultModel.fromJson(Map<String, dynamic> json) {
    return AuthResultModel(accessToken: json['access_token'] as String, refreshToken: json['refresh_token'] as String);
  }
}
