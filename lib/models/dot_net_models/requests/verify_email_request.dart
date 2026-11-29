class VerifyEmailRequest {
  final String? email;
  final String? otpCode;

  const VerifyEmailRequest({
    this.email,
    this.otpCode,
  });

  factory VerifyEmailRequest.fromJson(Map<String, dynamic> json) {
    return VerifyEmailRequest(
      email: json['email'] as String?,
      otpCode: json['otpCode'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (email != null) map['email'] = email;
    if (otpCode != null) map['otpCode'] = otpCode;
    return map;
  }
}
