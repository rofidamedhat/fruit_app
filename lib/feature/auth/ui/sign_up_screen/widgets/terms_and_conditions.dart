// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:tharwat_fruits_hub/core/const/app_colors.dart';
import 'package:tharwat_fruits_hub/core/helper/space.dart';
import 'package:tharwat_fruits_hub/core/themeing/text_styles.dart';

class TermsAndConditions extends StatefulWidget {
  const TermsAndConditions({super.key,required this.onChange});
  final ValueChanged<bool>? onChange;

  @override
  State<TermsAndConditions> createState() => _TermsAndConditionsState();
}

class _TermsAndConditionsState extends State<TermsAndConditions> {
  bool isTermsAccepted = false;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Checkbox(
          value: isTermsAccepted,
          onChanged: (value) {
            setState(() {
              isTermsAccepted = value!;
              widget.onChange!(isTermsAccepted);
            });
          },
          activeColor: AppColors.green37,
          hoverColor: Colors.amber,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(2.1),
            side: const BorderSide(color: AppColors.greyE1, width: 1.2),
          ),
        ),
        horizontalSpace(10),
        Expanded(
          child: RichText(
            textAlign: TextAlign.start,
            text: TextSpan(
              children: [
                TextSpan(
                  text: 'من خلال إنشاء حساب ، فإنك توافق على ',
                  style: TextStyles.font13Grey6BSemiBold.copyWith(
                    fontFamily: 'Cairo',
                  ),
                ),
                TextSpan(
                  text: 'الشروط\n والأحكام الخاصة بنا',
                  style: TextStyles.font13Green5DSemiBold.copyWith(
                    fontFamily: 'Cairo',
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
