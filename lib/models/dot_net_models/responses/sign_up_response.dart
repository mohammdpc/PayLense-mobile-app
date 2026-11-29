class SignUpResponse {
  final bool? success;
  final String? message;
  final String? userId;

  const SignUpResponse({
    this.success,
    this.message,
    this.userId,
  });

  factory SignUpResponse.fromJson(Map<String, dynamic> json) {
    return SignUpResponse(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      userId: json['userId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (success != null) map['success'] = success;
    if (message != null) map['message'] = message;
    if (userId != null) map['userId'] = userId;
    return map;
  }
}
