class UserModel {
  final String id;
  final String username;
  final String avatar;
  final String email;
  final String currentLanguageId;

  UserModel({
    required this.id,
    required this.username,
    required this.avatar,
    required this.email,
    required this.currentLanguageId,
  });

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id'] as String,
      username: map['username'] as String,
      avatar: map['avatar'] as String,
      email: map['email'] as String,
      currentLanguageId: map['current_language_id'] as String,
    );
  }
}
