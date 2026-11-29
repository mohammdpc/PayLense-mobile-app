class ResendOtpRequest {
  final String? identifier;

  const ResendOtpRequest({
    this.identifier,
  });

  factory ResendOtpRequest.fromJson(Map<String, dynamic> json) {
    return ResendOtpRequest(
      identifier: json['identifier'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (identifier != null) map['identifier'] = identifier;
    return map;
  }
}
