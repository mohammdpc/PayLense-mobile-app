class VerifyPhoneRequest {
  final String? phoneNumber;
  final String? otpCode;

  const VerifyPhoneRequest({
    this.phoneNumber,
    this.otpCode,
  });

  factory VerifyPhoneRequest.fromJson(Map<String, dynamic> json) {
    return VerifyPhoneRequest(
      phoneNumber: json['phoneNumber'] as String?,
      otpCode: json['otpCode'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (phoneNumber != null) map['phoneNumber'] = phoneNumber;
    if (otpCode != null) map['otpCode'] = otpCode;
    return map;
  }
}
