import 'package:flutter/material.dart';
import 'package:tharwat_fruits_hub/feature/navigations/ui/widget/active_nav_item.dart';
import 'package:tharwat_fruits_hub/feature/navigations/ui/widget/in_active_nav_item.dart';

class NavigationBarItem extends StatelessWidget {
  final String title;
  final String activeAsset;
  final String inActiveAsset;
  final bool isSelected;
  final Function() onTap;

  const NavigationBarItem({
    super.key,
    required this.isSelected,
    required this.activeAsset,
    required this.inActiveAsset,
    required this.onTap,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: isSelected
          ? ActiveItem(activeAsset: activeAsset, title: title)
          : InActiveItem(inActiveAsset: inActiveAsset),
    );
  }
}
