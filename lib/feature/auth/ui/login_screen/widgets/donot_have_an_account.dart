import 'package:flutter/material.dart';
import 'package:tharwat_fruits_hub/core/helper/navigation.dart';
import 'package:tharwat_fruits_hub/core/routes/routes.dart';
import 'package:tharwat_fruits_hub/core/themeing/text_styles.dart';

class DoNotHaveAnAccount extends StatelessWidget {
  const DoNotHaveAnAccount({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.pushNamed(Routes.signUpScreen);
      },
      child: RichText(
        textAlign: TextAlign.center,
        text: TextSpan(
          children: [
            TextSpan(
              text: 'لا تملك حساب؟ ',
              style: TextStyles.font15Grey56SemiBold.copyWith(
                fontFamily: 'Cairo',
              ),
            ),
            TextSpan(
              text: 'قم بأنشاء حساب',
              style: TextStyles.font16Green37Bold.copyWith(fontFamily: 'Cairo'),
            ),
          ],
        ),
      ),
    );
  }
}
