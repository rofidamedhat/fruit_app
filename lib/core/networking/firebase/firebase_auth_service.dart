import 'package:firebase_auth/firebase_auth.dart';

abstract class FirebaseAuthService {
  Future<User> signUp(String email, String name, String password);
  Future<User> login(String email, String password);
  Future<User> loginWithGoogle({required String serverClientId});
  Future<User> loginWithFacebook();
  Future deleteUser();
}
