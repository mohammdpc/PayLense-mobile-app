class UserProfileResponse {
  final bool? success;
  final UserProfileData? data;

  const UserProfileResponse({
    this.success,
    this.data,
  });

  factory UserProfileResponse.fromJson(Map<String, dynamic> json) {
    return UserProfileResponse(
      success: json['success'] as bool?,
      data: json['data'] != null
          ? UserProfileData.fromJson(json['data'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (success != null) map['success'] = success;
    if (data != null) map['data'] = data!.toJson();
    return map;
  }
}

class UserProfileData {
  final String? id;
  final String? fullName;
  final String? email;
  final String? phoneNumber;
  final bool? isEmailVerified;
  final bool? isPhoneVerified;

  const UserProfileData({
    this.id,
    this.fullName,
    this.email,
    this.phoneNumber,
    this.isEmailVerified,
    this.isPhoneVerified,
  });

  factory UserProfileData.fromJson(Map<String, dynamic> json) {
    return UserProfileData(
      id: json['id'] as String?,
      fullName: json['fullName'] as String?,
      email: json['email'] as String?,
      phoneNumber: json['phoneNumber'] as String?,
      isEmailVerified: json['isEmailVerified'] as bool?,
      isPhoneVerified: json['isPhoneVerified'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (id != null) map['id'] = id;
    if (fullName != null) map['fullName'] = fullName;
    if (email != null) map['email'] = email;
    if (phoneNumber != null) map['phoneNumber'] = phoneNumber;
    if (isEmailVerified != null) map['isEmailVerified'] = isEmailVerified;
    if (isPhoneVerified != null) map['isPhoneVerified'] = isPhoneVerified;
    return map;
  }
}
