class VerifyPhoneResponse {
  final bool? success;
  final String? message;

  const VerifyPhoneResponse({
    this.success,
    this.message,
  });

  factory VerifyPhoneResponse.fromJson(Map<String, dynamic> json) {
    return VerifyPhoneResponse(
      success: json['success'] as bool?,
      message: json['message'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (success != null) map['success'] = success;
    if (message != null) map['message'] = message;
    return map;
  }
}
