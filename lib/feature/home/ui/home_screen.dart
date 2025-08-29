import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tharwat_fruits_hub/core/helper/space.dart';
import 'package:tharwat_fruits_hub/feature/home/ui/widgets/adv_product_list.dart';
import 'package:tharwat_fruits_hub/feature/home/ui/widgets/best_seller_text.dart';
import 'package:tharwat_fruits_hub/feature/home/ui/widgets/fruit_list_view.dart';
import 'package:tharwat_fruits_hub/feature/home/ui/widgets/home_search_bar.dart';
import 'package:tharwat_fruits_hub/feature/home/ui/widgets/home_top_bar.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // bottomNavigationBar: CustomBottomNavBar(),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.only(right: 12.w, left: 12.w, top: 15.h),
          child: SingleChildScrollView(
            child: Column(
              children: [
                HomeTopBar(),
                verticalSpace(8),
                HomeSearchBar(),
                verticalSpace(8),
                AdvProductList(),
                verticalSpace(8),
                BostSellerText(),
                verticalSpace(8),
                FruitListView(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
