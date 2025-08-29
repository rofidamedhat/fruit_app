import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tharwat_fruits_hub/core/const/app_colors.dart';
import 'package:tharwat_fruits_hub/core/helper/space.dart';
import 'package:tharwat_fruits_hub/core/widgets/app_text_form_field.dart';
import 'package:tharwat_fruits_hub/feature/auth/logic/login_cubit/cubit/login_cubit.dart';

class LoginFormField extends StatefulWidget {
  const LoginFormField({super.key});

  @override
  State<LoginFormField> createState() => _LoginFormFieldState();
}

class _LoginFormFieldState extends State<LoginFormField> {
  bool isPasswordObsecured = true;

  @override
  Widget build(BuildContext context) {
    return Form(
      key: context.read<LoginCubit>().formKey,
      child: Column(
        children: [
          AppTextFormField(
            hintText: 'البريد الإلكتروني',
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'البريد الإلكتروني مطلوب';
              }
              return null;
            },
            controller: context.read<LoginCubit>().emailController,
          ),
          verticalSpace(15),
          AppTextFormField(
            hintText: 'كلمة المرور',
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'كلمة المرور مطلوبة';
              }
              return null;
            },
            controller: context.read<LoginCubit>().passwordController,
            isObscureText: isPasswordObsecured,
            suffixIcon: IconButton(
              onPressed: () {
                setState(() {
                  isPasswordObsecured = !isPasswordObsecured;
                });
              },
              icon: Icon(
                isPasswordObsecured ? Icons.visibility : Icons.visibility_off,
                color: AppColors.greyC7,
                size: 28,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
