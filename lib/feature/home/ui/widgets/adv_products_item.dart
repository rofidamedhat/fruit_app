import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tharwat_fruits_hub/core/const/app_colors.dart';
import 'package:tharwat_fruits_hub/core/helper/space.dart';
import 'package:tharwat_fruits_hub/core/themeing/text_styles.dart';

class AdvProductsItem extends StatelessWidget {
  const AdvProductsItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 160.h,
      width: 320.w,
      margin: EdgeInsets.only(left: 5.w),
      padding: EdgeInsets.all(5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.r),
        color: AppColors.whiteFC,
      ),
      child: Stack(
        children: [
          Align(
            alignment: Alignment.topLeft,
            child: Image.asset(
              'assets/images/fruits_icon.png',
              height: 150.h,
              width: 150.w,
            ),
          ),
          ClipPath(
            clipper: LeftCurveClipper(),
            child: Container(
              width: 205.w,
              color: AppColors.green54,
              padding: EdgeInsets.symmetric(horizontal: 20.h),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("عروض العيد ", style: TextStyles.font13whiteRequler),
                  verticalSpace(15),
                  Text("خصم 25%", style: TextStyles.font19WhiteBold),
                  verticalSpace(10),
                  Container(
                    height: 30.h,
                    width: 115.w,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(5.r),
                      color: AppColors.white,
                    ),
                    alignment: Alignment.center,
                    child: Center(
                      child: Text(
                        "تسوق الان ",
                        style: TextStyles.font13Green37Bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class LeftCurveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();

    path.moveTo(40, 0);
    path.quadraticBezierTo(20, size.height / 2, 40, size.height);
    path.lineTo(size.width, size.height);
    path.lineTo(size.width, 0);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
