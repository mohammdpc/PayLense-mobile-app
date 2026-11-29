class LogoutRequest {
  final String? refreshToken;

  const LogoutRequest({
    this.refreshToken,
  });

  factory LogoutRequest.fromJson(Map<String, dynamic> json) {
    return LogoutRequest(
      refreshToken: json['refreshToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (refreshToken != null) map['refreshToken'] = refreshToken;
    return map;
  }
}
