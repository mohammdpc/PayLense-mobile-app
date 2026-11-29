class Verify2FaRequest {
  final String? identifier;
  final String? code;

  const Verify2FaRequest({
    this.identifier,
    this.code,
  });

  factory Verify2FaRequest.fromJson(Map<String, dynamic> json) {
    return Verify2FaRequest(
      identifier: json['identifier'] as String?,
      code: json['code'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (identifier != null) map['identifier'] = identifier;
    if (code != null) map['code'] = code;
    return map;
  }
}
