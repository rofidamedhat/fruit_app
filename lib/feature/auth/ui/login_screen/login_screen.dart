import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tharwat_fruits_hub/core/const/app_colors.dart';
import 'package:tharwat_fruits_hub/core/const/app_images.dart';
import 'package:tharwat_fruits_hub/core/helper/space.dart';
import 'package:tharwat_fruits_hub/core/themeing/text_styles.dart';
import 'package:tharwat_fruits_hub/core/widgets/app_text_button.dart';
import 'package:tharwat_fruits_hub/feature/auth/logic/login_cubit/cubit/login_cubit.dart';
import 'package:tharwat_fruits_hub/feature/auth/ui/login_screen/widgets/donot_have_an_account.dart';
import 'package:tharwat_fruits_hub/feature/auth/ui/login_screen/widgets/login_bloc_builder.dart';
import 'package:tharwat_fruits_hub/feature/auth/ui/login_screen/widgets/login_form_field.dart';
import 'package:tharwat_fruits_hub/feature/auth/ui/login_screen/widgets/sign_with_social.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: AppColors.white,
        title: Text('تسجيل دخول', style: TextStyles.font19BlackBold),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 15.h),
            child: Column(
              children: [
                LoginFormField(),
                verticalSpace(15),
                Container(
                  alignment: Alignment.topLeft,
                  child: Text(
                    'نسيت كلمة المرور؟',
                    style: TextStyles.font13Green5DSemiBold,
                  ),
                ),
                verticalSpace(20),
                AppTextButton(
                  buttonText: 'تسجيل دخول',
                  textStyle: TextStyles.font16whiteBold,
                  onPressed: () {
                    validateAndLogin(context);
                  },
                ),
                verticalSpace(25),
                DoNotHaveAnAccount(),
                verticalSpace(30),
                Row(
                  children: [
                    Expanded(
                      child: Container(height: 1, color: AppColors.greyC7),
                    ),
                    Text('     أو     ', style: TextStyles.font16BlackSemiBold),
                    Expanded(
                      child: Container(height: 1, color: AppColors.greyC7),
                    ),
                  ],
                ),
                verticalSpace(15),
                SignWithSocial(
                  ontap: () {
                    context.read<LoginCubit>().emitLoginWithGoogleState(
                      serverClientId:
                          '279059128569-c73hm6m6tt2oeiuh9mmtv6arlvbqlf42.apps.googleusercontent.com',
                    );
                  },
                  socialImage: Assets.imagesSvgsGoogle,
                  socialName: 'جوجل',
                ),
                verticalSpace(15),
                SignWithSocial(
                  ontap: () {},
                  socialImage: Assets.imagesSvgsIphone,
                  socialName: 'أبل',
                ),
                verticalSpace(15),
                SignWithSocial(
                  ontap: () {
                    context.read<LoginCubit>().emitLoginWithFaceBookState();
                  },
                  socialImage: Assets.imagesSvgsFacebook,
                  socialName: 'فيسبوك',
                ),
                LoginBlocBuilder(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void validateAndLogin(BuildContext context) {
    if (context.read<LoginCubit>().formKey.currentState!.validate()) {
      context.read<LoginCubit>().emitLoginState();
    }
  }
}
