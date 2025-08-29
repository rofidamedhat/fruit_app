import 'package:firebase_auth/firebase_auth.dart';

class UserModel {
  String email;
  String name;
  String userId;

  UserModel({required this.email, required this.name, required this.userId});

  factory UserModel.fromFirebaseUser(User user) {
    return UserModel(
      email: user.email ?? '',
      name: user.displayName ?? '',
      userId: user.uid,
    );
  }
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      email: json['email'],
      name: json['name'],
      userId: json['userId'],
    );
  }
  toMap() {
    return {'email': email, 'name': name, 'userId': userId};
  }
}
