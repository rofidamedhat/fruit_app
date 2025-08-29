import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:svg_flutter/svg_flutter.dart';
import 'package:tharwat_fruits_hub/core/const/app_colors.dart';
import 'package:tharwat_fruits_hub/core/const/app_images.dart';
import 'package:tharwat_fruits_hub/core/themeing/text_styles.dart';


class HomeSearchBar extends StatelessWidget {
  const HomeSearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    return SearchBar(
      backgroundColor: MaterialStateProperty.all(AppColors.whiteF7),
      // shadowColor: MaterialStateProperty.all(Color()),
      elevation: MaterialStateProperty.all(0.2),
      shape: MaterialStateProperty.all(
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
      ),
      keyboardType: TextInputType.text,
      leading: IconButton(
        icon: SvgPicture.asset(Assets.imagesSvgsSearch, height: 22.h),
        onPressed: () {},
      ),
      hintText: 'ابحث عن.......',
      hintStyle: MaterialStateProperty.all(TextStyles.font13Grey9EReg),
      trailing: [
        IconButton(
          icon: SvgPicture.asset(Assets.imagesSvgsFilter, height: 18.h),
          onPressed: () {},
        ),
      ],
    );
  }
}
