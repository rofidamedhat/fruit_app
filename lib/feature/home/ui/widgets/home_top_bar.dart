import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:svg_flutter/svg.dart';
import 'package:tharwat_fruits_hub/core/const/app_colors.dart';
import 'package:tharwat_fruits_hub/core/const/app_images.dart';
import 'package:tharwat_fruits_hub/core/helper/navigation.dart';
import 'package:tharwat_fruits_hub/core/helper/shared_pref_helper.dart';
import 'package:tharwat_fruits_hub/core/helper/space.dart';
import 'package:tharwat_fruits_hub/core/routes/routes.dart';
import 'package:tharwat_fruits_hub/core/themeing/text_styles.dart';

class HomeTopBar extends StatelessWidget {
  const HomeTopBar({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 54,
      child: Row(
        children: [
          CircleAvatar(
            radius: 25,
            backgroundColor: AppColors.green54,
            child: Image.asset('assets/images/boy_avatar.png'),
          ),
          horizontalSpace(15),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('صباح الخير !..', style: TextStyles.font16Grey9EReguler),
              Text('أحمد مصطفي', style: TextStyles.font16BlackSemiBold),
            ],
          ),
          Spacer(),
          GestureDetector(
            onTap: () async {
              await FirebaseAuth.instance.signOut();
              await SharedPrefHelper.clearAllData();

              context.pushReplacementNamed(Routes.loginScreen);
            },
            child: CircleAvatar(
              radius: 22,
              backgroundColor: AppColors.greenE4,
              child: SvgPicture.asset(
                Assets.imagesSvgsNotification,
                height: 25,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
