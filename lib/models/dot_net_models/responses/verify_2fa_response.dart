class Verify2FaResponse {
  final bool? success;
  final String? token;
  final String? refreshToken;
  final String? message;

  const Verify2FaResponse({
    this.success,
    this.token,
    this.refreshToken,
    this.message,
  });

  factory Verify2FaResponse.fromJson(Map<String, dynamic> json) {
    return Verify2FaResponse(
      success: json['success'] as bool?,
      token: json['token'] as String?,
      refreshToken: json['refreshToken'] as String?,
      message: json['message'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (success != null) map['success'] = success;
    if (token != null) map['token'] = token;
    if (refreshToken != null) map['refreshToken'] = refreshToken;
    if (message != null) map['message'] = message;
    return map;
  }
}
