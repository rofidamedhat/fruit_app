import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:svg_flutter/svg.dart';
import 'package:tharwat_fruits_hub/core/const/app_colors.dart';
import 'package:tharwat_fruits_hub/core/helper/space.dart';
import 'package:tharwat_fruits_hub/core/themeing/text_styles.dart';

class ActiveItem extends StatelessWidget {
  const ActiveItem({super.key, required this.activeAsset, required this.title});
  final String activeAsset;
  final String title;
  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.topRight,
      children: [
        Container(
          height: 30.h,
          padding: EdgeInsets.only(
            right: 10.w,
            left: 10.w,
            top: 8.h,
            bottom: 8.h,
          ),
          margin: EdgeInsets.all(8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            color: AppColors.greyE5,
          ),
          child: Row(
            children: [
              horizontalSpace(25),
              Text(
                title,
                style: TextStyles.font11Green37SemiBold,
                textAlign: TextAlign.left,
              ),
            ],
          ),
        ),
        Positioned(
          right: 0,
          top: 0,
          bottom: 0,
          child: CircleAvatar(
            backgroundColor: AppColors.green37,
            radius: 18.r,
            child: SvgPicture.asset(
              activeAsset,
              width: 18.w,
              color: AppColors.white,
            ),
          ),
        ),
      ],
    );
  }
}
