import 'package:flutter/material.dart';
import 'package:tharwat_fruits_hub/core/themeing/text_styles.dart';

class BostSellerText extends StatelessWidget {
  const BostSellerText({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text('الأكثر مبيعًا', style: TextStyles.font16BlackBold),
        Spacer(),
        Text('المزيد', style: TextStyles.font13Grey9EReg),
      ],
    );
  }
}
