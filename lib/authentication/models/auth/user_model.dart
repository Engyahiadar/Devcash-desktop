// in user_model.dart
class UserModel {
  final int userId;
  final int levelId;
  final int typeId;
  final String userName;
  final String email;
  final String password; // typically not returned by API
  final String? emailVerifiedAt;
  final String? avatar;        // filename or full URL
  final String? avatarBaseUrl; // "http://localhost:8000/storage/avatars/"
  final String? biography;
  final String registrationDate;
  final bool isAdmin;
  final int totalXp;
  final int rank;

  UserModel({
    required this.userId,
    required this.levelId,
    required this.typeId,
    required this.userName,
    required this.email,
    required this.password,
    this.emailVerifiedAt,
    this.avatar,
    this.avatarBaseUrl,
    this.biography,
    required this.registrationDate,
    required this.isAdmin,
    required this.totalXp,
    required this.rank,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      userId: json['id'] ?? json['UserID'] ?? 0,
      levelId: json['level_id'] ?? json['LevelID'] ?? 0,
      typeId: json['type_id'] ?? json['TypeID'] ?? 0,
      userName: json['name'] ?? json['UserName'] ?? '',
      email: json['email'] ?? json['Email'] ?? '',
      password: json['Password'] ?? '', // usually empty
      emailVerifiedAt: json['email_verified_at'],
      avatar: json['Avatar'],
      avatarBaseUrl: json['avatar_url'],
      biography: json['Biography'],
      registrationDate: json['created_at'] ?? json['RegistrationDate'] ?? '',
      isAdmin: (json['Is_Admin'] ?? false) is bool
          ? (json['Is_Admin'] ?? false)
          : ((json['Is_Admin'] ?? 0) == 1),
      totalXp: json['TotalXP'] ?? 0,
      rank: json['rank'] ?? json['Rank'] ?? 0,
    );
  }

  UserModel copyWith({
    int? userId,
    int? levelId,
    int? typeId,
    String? userName,
    String? email,
    String? password,
    String? emailVerifiedAt,
    String? avatar,
    String? avatarBaseUrl,
    String? biography,
    String? registrationDate,
    bool? isAdmin,
    int? totalXp,
    int? rank,
  }) {
    return UserModel(
      userId: userId ?? this.userId,
      levelId: levelId ?? this.levelId,
      typeId: typeId ?? this.typeId,
      userName: userName ?? this.userName,
      email: email ?? this.email,
      password: password ?? this.password,
      emailVerifiedAt: emailVerifiedAt ?? this.emailVerifiedAt,
      avatar: avatar ?? this.avatar,
      avatarBaseUrl: avatarBaseUrl ?? this.avatarBaseUrl,
      biography: biography ?? this.biography,
      registrationDate: registrationDate ?? this.registrationDate,
      isAdmin: isAdmin ?? this.isAdmin,
      totalXp: totalXp ?? this.totalXp,
      rank: rank ?? this.rank,
    );
  }
}
