import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tharwat_fruits_hub/feature/home/ui/widgets/fruit_list_view_item.dart';

class FruitListView extends StatelessWidget {
  const FruitListView({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemCount: 10,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12.w,
        mainAxisSpacing: 8.h,
        childAspectRatio:163/214,// 0.755,
      ),
      itemBuilder: (context, index) {
        return FruitListViewItem(
          prodImage: 'assets/images/watermelon.png',
          prodName: 'بطيخ',
          prodPrice: '20',
        );
      },
    );
  }
}
