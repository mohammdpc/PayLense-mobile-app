class SignInResponse {
  final bool? success;
  final String? token;
  final String? refreshToken;
  final bool? requiresTwoFactor;
  final String? message;

  const SignInResponse({
    this.success,
    this.token,
    this.refreshToken,
    this.requiresTwoFactor,
    this.message,
  });

  factory SignInResponse.fromJson(Map<String, dynamic> json) {
    return SignInResponse(
      success: json['success'] as bool?,
      token: json['token'] as String?,
      refreshToken: json['refreshToken'] as String?,
      requiresTwoFactor: json['requiresTwoFactor'] as bool?,
      message: json['message'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (success != null) map['success'] = success;
    if (token != null) map['token'] = token;
    if (refreshToken != null) map['refreshToken'] = refreshToken;
    if (requiresTwoFactor != null) map['requiresTwoFactor'] = requiresTwoFactor;
    if (message != null) map['message'] = message;
    return map;
  }
}
