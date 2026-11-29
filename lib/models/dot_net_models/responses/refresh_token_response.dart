class RefreshTokenResponse {
  final bool? success;
  final String? token;
  final String? refreshToken;

  const RefreshTokenResponse({
    this.success,
    this.token,
    this.refreshToken,
  });

  factory RefreshTokenResponse.fromJson(Map<String, dynamic> json) {
    return RefreshTokenResponse(
      success: json['success'] as bool?,
      token: json['token'] as String?,
      refreshToken: json['refreshToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (success != null) map['success'] = success;
    if (token != null) map['token'] = token;
    if (refreshToken != null) map['refreshToken'] = refreshToken;
    return map;
  }
}
