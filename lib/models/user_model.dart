class User {
  final String id;
  final String accountName;
  final String currency;
  final String accountStatus;
  final DateTime createdAt;

  const User({
    required this.id,
    required this.accountName,
    required this.currency,
    required this.accountStatus,
    required this.createdAt,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] as String? ?? '',
      accountName: json['accountName'] as String? ?? json['account_name'] as String? ?? '',
      currency: json['currency'] as String? ?? '',
      accountStatus: json['accountStatus'] as String? ?? json['account_status'] as String? ?? '',
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'] as String)
          : (json['created_at'] != null
              ? DateTime.parse(json['created_at'] as String)
              : DateTime.now()),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'accountName': accountName,
      'currency': currency,
      'accountStatus': accountStatus,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  User copyWith({
    String? id,
    String? accountName,
    String? currency,
    String? accountStatus,
    DateTime? createdAt,
  }) {
    return User(
      id: id ?? this.id,
      accountName: accountName ?? this.accountName,
      currency: currency ?? this.currency,
      accountStatus: accountStatus ?? this.accountStatus,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
