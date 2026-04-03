import 'package:ucode/model/language_model.dart';

class UserModel {
  final String id;
  final String username;
  final int avatar;
  final String currentLanguageId;


  UserModel({
    required this.id,
    required this.username,
    required this.avatar,
    required this.currentLanguageId,
  });

  
  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id'] as String,
      username: map['username'] as String,
      avatar: map['avatar'] as int,
      currentLanguageId: map['current_language_id'] as String,
    );
  }
}
