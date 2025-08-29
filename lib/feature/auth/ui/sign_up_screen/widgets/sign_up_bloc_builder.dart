import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tharwat_fruits_hub/core/helper/build_error_dialog.dart';
import 'package:tharwat_fruits_hub/core/helper/build_loading_indicator.dart';
import 'package:tharwat_fruits_hub/core/helper/navigation.dart';
import 'package:tharwat_fruits_hub/core/routes/routes.dart';
import 'package:tharwat_fruits_hub/feature/auth/logic/sign_up_cubit/sign_up_cubit.dart';
import 'package:tharwat_fruits_hub/feature/auth/logic/sign_up_cubit/sign_up_state.dart';

class SignUpBlocBuilder extends StatelessWidget {
  const SignUpBlocBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<SignUpCubit, SignUpState>(
      child: SizedBox.shrink(),
      listenWhen: (context, current) =>
          current is Success || current is Failure || current is Loading,
      listener: (BuildContext context, state) {
        state.whenOrNull(
          loading: () {
            return buildLoadingIndicator(context);
          },
          success: (data) {
            context.pop();
            context.pushNamed(Routes.navigationScreen);
          },
          failure: (error) {
            context.pop();
            buildErrorDialod(context, error);
          },
        );
      },
    );
  }
}
