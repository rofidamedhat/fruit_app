// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tharwat_fruits_hub/core/const/app_colors.dart';
import 'package:tharwat_fruits_hub/core/helper/space.dart';
import 'package:tharwat_fruits_hub/core/themeing/text_styles.dart';

class FruitListViewItem extends StatelessWidget {
  const FruitListViewItem({
    super.key,
    required this.prodImage,
    required this.prodName,
    required this.prodPrice,
  });
  final String prodImage;
  final String prodName;
  final String prodPrice;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10.r),
        color: AppColors.greyF2,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Align(
            alignment: Alignment.topRight,
            child: Icon(Icons.favorite_border, color: AppColors.black),
          ),
          Image.asset(
            prodImage,
            fit: BoxFit.fill,
          ), 
          Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    prodName,
                    style: TextStyles.font13BlackSemiBold,
                  ), 
                  verticalSpace(10),
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: '$prodPrice جنيه ',
                          style: TextStyles.font13Orange1FBold,
                        ),
                        TextSpan(
                          text: '/ الكيلو ',
                          style: TextStyles.font13Orange1FReg,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              Spacer(),
              Container(
                margin: EdgeInsets.only(top: 15.h),
                padding: EdgeInsets.all(5),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30.r),
                  color: AppColors.green37,
                ),
                child: Icon(Icons.add, size: 25.h, color: AppColors.white),
              ),
            ],
          ),
          verticalSpace(15),
        ],
      ),
    );
  }
}
