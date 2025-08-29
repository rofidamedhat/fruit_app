import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tharwat_fruits_hub/core/helper/build_error_dialog.dart';
import 'package:tharwat_fruits_hub/core/helper/space.dart';
import 'package:tharwat_fruits_hub/core/themeing/text_styles.dart';
import 'package:tharwat_fruits_hub/core/widgets/app_text_button.dart';
import 'package:tharwat_fruits_hub/feature/auth/logic/sign_up_cubit/sign_up_cubit.dart';
import 'package:tharwat_fruits_hub/feature/auth/ui/sign_up_screen/widgets/already_have_an_account.dart';
import 'package:tharwat_fruits_hub/feature/auth/ui/sign_up_screen/widgets/sign_up_bloc_builder.dart';
import 'package:tharwat_fruits_hub/feature/auth/ui/sign_up_screen/widgets/sign_up_form_field.dart';
import 'package:tharwat_fruits_hub/feature/auth/ui/sign_up_screen/widgets/terms_and_conditions.dart';

// ignore: must_be_immutable
class SignUpBody extends StatelessWidget {
  SignUpBody({super.key});
  bool isTermsAccepted = false;
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 15.h),
          child: Column(
            children: [
              SignUpFormField(),
              verticalSpace(15),

              TermsAndConditions(
                onChange: (bool value) {
                  isTermsAccepted = value;
                },
              ),
              verticalSpace(20),
              AppTextButton(
                buttonText: 'إنشاء حساب جديد',
                textStyle: TextStyles.font16whiteBold,
                onPressed: () {
                  validateAndSignUp(context);
                },
              ),
              verticalSpace(25),
              AlreadyHaveAnAccount(),
              SignUpBlocBuilder(),
            ],
          ),
        ),
      ),
    );
  }

  void validateAndSignUp(BuildContext context) {
    if (context.read<SignUpCubit>().formKey.currentState!.validate()) {
      if (isTermsAccepted) {
        context.read<SignUpCubit>().emitSignUpState();
      } else {
        buildErrorDialod(context, 'يجب قبول الشروط والاحكام');
      }
    }
  }
}
