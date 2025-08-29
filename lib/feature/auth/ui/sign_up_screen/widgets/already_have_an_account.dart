import 'package:flutter/material.dart';
import 'package:tharwat_fruits_hub/core/helper/navigation.dart';
import 'package:tharwat_fruits_hub/core/themeing/text_styles.dart';

class AlreadyHaveAnAccount extends StatelessWidget {
  const AlreadyHaveAnAccount({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.pop();
      },
      child: RichText(
        textAlign: TextAlign.center,
        text: TextSpan(
          children: [
            TextSpan(
              text: ' تمتلك حساب بالفعل؟',
              style: TextStyles.font15Grey56SemiBold.copyWith(
                fontFamily: 'Cairo',
              ),
            ),
            TextSpan(
              text: ' تسجيل دخول ',
              style: TextStyles.font16Green37Bold.copyWith(fontFamily: 'Cairo'),
            ),
          ],
        ),
      ),
    );
  }
}
