// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:tharwat_fruits_hub/core/const/backend_endpoint.dart';
import 'package:tharwat_fruits_hub/core/networking/app_result.dart';
import 'package:tharwat_fruits_hub/core/networking/data_base_service.dart';
import 'package:tharwat_fruits_hub/core/networking/errors/error.dart';
import 'package:tharwat_fruits_hub/core/networking/errors/exceptions.dart';
import 'package:tharwat_fruits_hub/core/networking/firebase/firebase_auth_service.dart';
import 'package:tharwat_fruits_hub/feature/auth/data/models/user_model.dart';

class AuthRepo {
  final FirebaseAuthService _firebaseAuthService;
  final DataBaseService _dataBaseService;
  AuthRepo(this._firebaseAuthService, this._dataBaseService);
  //authentication
  Future<AppResult<UserModel>> signUp(
    String email,
    String name,
    String password,
  ) async {
    User? user;
    try {
      user = await _firebaseAuthService.signUp(email, name, password);
      final userModel = UserModel(email: email, name: name, userId: user.uid);
      await addUserData(user: userModel);
      return AppResult.success(userModel);
    } on CustomException catch (e) {
      deleteUser(user);
      return AppResult.failure(ServerError(message: e.toString()));
    } catch (e) {
      deleteUser(user);
      log(
        'Exception in AuthRepoImpl.createUserWithEmailAndPassword: ${e.toString()}',
      );
      return AppResult.failure(ServerError(message: e.toString()));
    }
  }

  void deleteUser(User? user) {
    if (user != null) {
      _firebaseAuthService.deleteUser();
    }
  }

  Future<AppResult<UserModel>> login(String email, String password) async {
    try {
      final user = await _firebaseAuthService.login(email, password);
      var userModel = await getUserData(userId: user.uid);
      return AppResult.success(userModel);
    } on CustomException catch (e) {
      return AppResult.failure(ServerError(message: e.toString()));
    } catch (e) {
      log(
        'Exception in AuthRepoImpl.LOGIN_WITH_EMIAL_AND_PASSWORD: ${e.toString()}',
      );
      return AppResult.failure(ServerError(message: e.toString()));
    }
  }

  Future<AppResult<UserModel>> loginWithGoogle(String serverClientId) async {
    try {
      final user = await _firebaseAuthService.loginWithGoogle(serverClientId: serverClientId);
      final isUserExist = await _dataBaseService.checkData(
        path: BackendEndpoint.checkUserData,
        documentId: user.uid,
      );
      if (!isUserExist) {
        await addUserData(user: UserModel.fromFirebaseUser(user));
      } else {
        await getUserData(userId: user.uid);
      }
      return AppResult.success(UserModel.fromFirebaseUser(user));
    } catch (e) {
      log('Exception in AuthRepoImpl.LOGIN_WITH_GOOGLE: ${e.toString()}');
      return AppResult.failure(ServerError(message: e.toString()));
    }
  }

  Future<AppResult<UserModel>> loginWithFacebook() async {
    User? user;
    try {
      user = await _firebaseAuthService.loginWithFacebook();
      final userModel = UserModel.fromFirebaseUser(user);
      final isUserExist = await _dataBaseService.checkData(
        path: BackendEndpoint.checkUserData,
        documentId: user.uid,
      );
      if (!isUserExist) {
        await addUserData(user: UserModel.fromFirebaseUser(user));
      } else {
        await getUserData(userId: user.uid);
      }
      return AppResult.success(userModel);
    } catch (e) {
      deleteUser(user);
      log('Exception in AuthRepoImpl.LOGIN_WITH_FACEBOOK: ${e.toString()}');
      return AppResult.failure(ServerError(message: e.toString()));
    }
  }

  /// FIRESTORE
  /// مش بحط return type عشان هتسعملها جوا دول تانيه ليها محدد
  Future addUserData({required UserModel user}) async {
    await _dataBaseService.addData(
      path: BackendEndpoint.addUserData,
      data: user.toMap(),
      documentId: user.userId,
    );
  }

  Future<UserModel> getUserData({required String userId}) async {
    final data = await _dataBaseService.getData(
      path: BackendEndpoint.getUserData,
      documentId: userId,
    );
    return UserModel.fromJson(data);
  }
}
