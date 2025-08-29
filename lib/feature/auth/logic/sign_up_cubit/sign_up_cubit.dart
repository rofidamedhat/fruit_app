import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tharwat_fruits_hub/core/helper/shared_pref_helper.dart';
import 'package:tharwat_fruits_hub/core/networking/app_result.dart';
import 'package:tharwat_fruits_hub/feature/auth/data/repos/auth_repo.dart';
import 'package:tharwat_fruits_hub/feature/auth/logic/sign_up_cubit/sign_up_state.dart';

class SignUpCubit extends Cubit<SignUpState> {
  final AuthRepo authRepo;
  SignUpCubit(this.authRepo) : super(SignUpState.initial());

  TextEditingController emailController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  void emitSignUpState() async {
    emit(SignUpState.loading());
    final response = await authRepo.signUp(
      emailController.text,
      nameController.text,
      passwordController.text,
    );
    response.when(
      success: (user) async {
        await SharedPrefHelper.saveUserId(user.userId);
        emit(SignUpState.success(user));
      },
      failure: (error) => emit(SignUpState.failure(error.message)),
    );
  }
}
