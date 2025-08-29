import 'package:flutter/material.dart';
import 'package:svg_flutter/svg_flutter.dart';
import 'package:tharwat_fruits_hub/core/helper/navigation.dart';
import 'package:tharwat_fruits_hub/core/helper/space.dart';
import 'package:tharwat_fruits_hub/core/routes/routes.dart';
import 'package:tharwat_fruits_hub/core/themeing/text_styles.dart';

class PageViewItem extends StatelessWidget {
  const PageViewItem({
    super.key,
    required this.isVisible,
    required this.backgroundImage,
    required this.image,
    required this.title,
    required this.subTitle,
  });
  final bool isVisible;
  final String backgroundImage;
  final String image;
  final Widget title;
  final String subTitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          height: MediaQuery.of(context).size.height * 0.5,
          child: Stack(
            children: [
              Positioned.fill(
                child: SvgPicture.asset(backgroundImage, fit: BoxFit.fill),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                left: 0,
                child: SvgPicture.asset(image),
              ),

              Visibility(
                visible: isVisible,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: GestureDetector(
                    onTap: () {
                      context.pushReplacementNamed(Routes.loginScreen);
                    },
                    child: Text('تخط', style: TextStyles.font13Grey9EReg),
                  ),
                ),
              ),
            ],
          ),
        ),
        verticalSpace(35),
        title,
        verticalSpace(24),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 5),
          child: Text(
            subTitle,
            style: TextStyles.font15Grey56SemiBold,
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }
}
