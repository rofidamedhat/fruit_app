import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:svg_flutter/svg.dart';
import 'package:tharwat_fruits_hub/core/const/app_colors.dart';
import 'package:tharwat_fruits_hub/core/helper/space.dart';
import 'package:tharwat_fruits_hub/core/themeing/text_styles.dart';

class SignWithSocial extends StatelessWidget {
  final VoidCallback ontap;
  final String socialImage;
  final String socialName;
  const SignWithSocial({
    super.key,
    required this.ontap,
    required this.socialImage,
    required this.socialName,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ontap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 15.h),
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.greyE1, width: 1.2),
          borderRadius: BorderRadius.circular(16.r),
          color: AppColors.white,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SvgPicture.asset(socialImage, height: 20.h),
            horizontalSpace(40),
            Text(
              'تسجيل بواسطه $socialName',
              style: TextStyles.font16BlackSemiBold,
            ),
          ],
        ),
      ),
    );
  }
}
