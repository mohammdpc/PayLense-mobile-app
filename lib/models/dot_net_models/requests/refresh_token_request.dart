class RefreshTokenRequest {
  final String? token;
  final String? refreshToken;

  const RefreshTokenRequest({
    this.token,
    this.refreshToken,
  });

  factory RefreshTokenRequest.fromJson(Map<String, dynamic> json) {
    return RefreshTokenRequest(
      token: json['token'] as String?,
      refreshToken: json['refreshToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (token != null) map['token'] = token;
    if (refreshToken != null) map['refreshToken'] = refreshToken;
    return map;
  }
}
