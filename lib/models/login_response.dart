
class LoginResponse {
  LoginResponse({
      String? accessToken,
      String? tokenType,
      num? expiresInSeconds,}){
    _accessToken = accessToken;
    _tokenType = tokenType;
    _expiresInSeconds = expiresInSeconds;
}

  LoginResponse.fromJson(dynamic json) {
    _accessToken = json['accessToken'];
    _tokenType = json['tokenType'];
    _expiresInSeconds = json['expiresInSeconds'];
  }
  String? _accessToken;
  String? _tokenType;
  num? _expiresInSeconds;
LoginResponse copyWith({  String? accessToken,
  String? tokenType,
  num? expiresInSeconds,
}) => LoginResponse(  accessToken: accessToken ?? _accessToken,
  tokenType: tokenType ?? _tokenType,
  expiresInSeconds: expiresInSeconds ?? _expiresInSeconds,
);
  String? get accessToken => _accessToken;
  String? get tokenType => _tokenType;
  num? get expiresInSeconds => _expiresInSeconds;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['accessToken'] = _accessToken;
    map['tokenType'] = _tokenType;
    map['expiresInSeconds'] = _expiresInSeconds;
    return map;
  }

}