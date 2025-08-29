import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tharwat_fruits_hub/core/const/app_colors.dart';
import 'package:tharwat_fruits_hub/core/helper/space.dart';
import 'package:tharwat_fruits_hub/core/widgets/app_text_form_field.dart';
import 'package:tharwat_fruits_hub/feature/auth/logic/sign_up_cubit/sign_up_cubit.dart';

class SignUpFormField extends StatefulWidget {
  const SignUpFormField({super.key});

  @override
  State<SignUpFormField> createState() => _SignUpFormFieldState();
}

class _SignUpFormFieldState extends State<SignUpFormField> {
  bool isPasswordObsecured = true;

  @override
  Widget build(BuildContext context) {
    return Form(
      key: context.read<SignUpCubit>().formKey,
      child: Column(
        children: [
          AppTextFormField(
            hintText: 'الاسم كامل',
            controller: context.read<SignUpCubit>().nameController,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'الاسم مطلوب';
              }
              return null;
            },
          ),
          verticalSpace(15),
          AppTextFormField(
            hintText: 'البريد الإلكتروني',
            controller: context.read<SignUpCubit>().emailController,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'البريد الإلكتروني مطلوب';
              }
              return null;
            },
          ),
          verticalSpace(15),

          AppTextFormField(
            hintText: 'كلمة المرور',
            controller: context.read<SignUpCubit>().passwordController,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'كلمة المرور مطلوبة';
              }
              return null;
            },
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
