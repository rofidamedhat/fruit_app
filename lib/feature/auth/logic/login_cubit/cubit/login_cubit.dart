import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tharwat_fruits_hub/core/helper/shared_pref_helper.dart';
import 'package:tharwat_fruits_hub/core/networking/app_result.dart';
import 'package:tharwat_fruits_hub/feature/auth/data/repos/auth_repo.dart';
import 'package:tharwat_fruits_hub/feature/auth/logic/login_cubit/cubit/login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  final AuthRepo authRepo;
  LoginCubit(this.authRepo) : super(LoginState.initial());

  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  void emitLoginState() async {
    emit(LoginState.loading());
    final response = await authRepo.login(
      emailController.text,
      passwordController.text,
    );
    response.when(
      success: (success) async {
        await SharedPrefHelper.saveUserId(success.userId);
        emit(LoginState.success(success));
      },
      failure: (error) => emit(LoginState.failure(error.message)),
    );
  }

  void emitLoginWithGoogleState({required String serverClientId}) async {
    emit(LoginState.loading());
    final response = await authRepo.loginWithGoogle(serverClientId);
    response.when(
      success: (success) async {
        await SharedPrefHelper.saveUserId(success.userId);
        emit(LoginState.success(success));
      },
      failure: (error) => emit(LoginState.failure(error.message)),
    );
  }

  void emitLoginWithFaceBookState() async {
    emit(LoginState.loading());
    final response = await authRepo.loginWithFacebook();
    response.when(
      success: (success) async {
        await SharedPrefHelper.saveUserId(success.userId);
        emit(LoginState.success(success));
      },
      failure: (error) => emit(LoginState.failure(error.message)),
    );
  }
}
