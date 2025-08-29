import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tharwat_fruits_hub/core/const/app_colors.dart';
import 'package:tharwat_fruits_hub/core/const/app_images.dart';
import 'package:tharwat_fruits_hub/feature/home/ui/home_screen.dart';
import 'package:tharwat_fruits_hub/feature/navigations/ui/widget/nav_bar_item.dart';

class NavigationScreen extends StatefulWidget {
  const NavigationScreen({super.key});

  @override
  State<NavigationScreen> createState() => _NavigationScreenState();
}

class _NavigationScreenState extends State<NavigationScreen> {
  int selectedIndex = 0;

  List<Map<String, dynamic>> navigationItems = [
    {
      'title': 'الرئيسية',
      'activeAsset': Assets.imagesSvgsHomeActive,
      'inActiveAsset': Assets.imagesSvgsHome,
    },
    {
      'title': 'المنتجات',
      'activeAsset': Assets.imagesSvgsProductsActive,
      'inActiveAsset': Assets.imagesSvgsProducts,
    },
    {
      'title': 'سلة التسوق',
      'activeAsset': Assets.imagesSvgsShoppingCartActive,
      'inActiveAsset': Assets.imagesSvgsShoppingCart,
    },

    {
      'title': 'حسابي',
      'activeAsset': Assets.imagesSvgsUserActive,
      'inActiveAsset': Assets.imagesSvgsUser,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: IndexedStack(
          index: selectedIndex,
          children: [
            const HomeScreen(),
            Center(child: Text('Categories')),
            Center(child: Text('Categories')),
            Center(child: Text('Wishlist')),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        alignment: Alignment.center,
        height: 70.h,
        decoration: ShapeDecoration(
          color: AppColors.whiteF7,
          shadows: [
            BoxShadow(
              color: Color(0x19000000),
              blurRadius: 7,
              offset: Offset(0, -3),
              spreadRadius: 0,
            ),
          ],
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(30.r),
              topRight: Radius.circular(30.r),
            ),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: navigationItems.asMap().entries.map<Widget>((MapEntry e) {
            int index = e.key;
            Map value = e.value;
            return NavigationBarItem(
              title: value['title'],
              activeAsset: value['activeAsset'],
              inActiveAsset: value['inActiveAsset'],
              isSelected: selectedIndex == index,
              onTap: () {
                setState(() {
                  selectedIndex = index;
                });
              },
            );
          }).toList(),
        ),
      ),
    );
  }
}
