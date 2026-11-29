class SignUpRequest {
  final String? fullName;
  final String? email;
  final String? phoneNumber;
  final String? password;

  const SignUpRequest({
    this.fullName,
    this.email,
    this.phoneNumber,
    this.password,
  });

  factory SignUpRequest.fromJson(Map<String, dynamic> json) {
    return SignUpRequest(
      fullName: json['fullName'] as String?,
      email: json['email'] as String?,
      phoneNumber: json['phoneNumber'] as String?,
      password: json['password'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (fullName != null) map['fullName'] = fullName;
    if (email != null) map['email'] = email;
    if (phoneNumber != null) map['phoneNumber'] = phoneNumber;
    if (password != null) map['password'] = password;
    return map;
  }
}
