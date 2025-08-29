import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:svg_flutter/svg.dart';

class InActiveItem extends StatelessWidget {
  const InActiveItem({super.key, required this.inActiveAsset});
  final String inActiveAsset;
  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(inActiveAsset, width: 18.w);
  }
}
