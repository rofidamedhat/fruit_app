import 'package:flutter/material.dart';
import 'package:tharwat_fruits_hub/core/const/app_colors.dart';
import 'package:tharwat_fruits_hub/core/helper/navigation.dart';
import 'package:tharwat_fruits_hub/core/themeing/text_styles.dart';
import 'package:tharwat_fruits_hub/feature/auth/ui/sign_up_screen/widgets/sign_up_body.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            context.pop();
          },
          icon: Icon(Icons.arrow_back_ios_rounded),
        ),
        centerTitle: true,
        backgroundColor: AppColors.white,
        title: Text('حساب جديد', style: TextStyles.font19BlackBold),
      ),
      body: SignUpBody(),
    );
  }
  
 
}
