class SignInRequest {
  final String? identifier;
  final String? password;

  const SignInRequest({
    this.identifier,
    this.password,
  });

  factory SignInRequest.fromJson(Map<String, dynamic> json) {
    return SignInRequest(
      identifier: json['identifier'] as String?,
      password: json['password'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (identifier != null) map['identifier'] = identifier;
    if (password != null) map['password'] = password;
    return map;
  }
}
