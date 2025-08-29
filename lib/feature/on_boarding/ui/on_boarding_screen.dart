import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tharwat_fruits_hub/core/const/app_colors.dart';
import 'package:tharwat_fruits_hub/core/const/app_keys.dart';
import 'package:tharwat_fruits_hub/core/helper/navigation.dart';
import 'package:tharwat_fruits_hub/core/helper/shared_pref_helper.dart';
import 'package:tharwat_fruits_hub/core/helper/space.dart';
import 'package:tharwat_fruits_hub/core/routes/routes.dart';
import 'package:tharwat_fruits_hub/core/themeing/text_styles.dart';
import 'package:tharwat_fruits_hub/core/widgets/app_text_button.dart';
import 'package:tharwat_fruits_hub/feature/on_boarding/ui/widgets/on_boarding_page_view.dart';

class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({super.key});

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  late PageController pageController;
  int currentPage = 0;
  @override
  void initState() {
    super.initState();
    pageController = PageController();
    pageController.addListener(() {
      setState(() {
        currentPage = pageController.page!.toInt();
      });
    });
  }

  @override
  void dispose() {
    super.dispose();
    pageController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Column(
          children: [
            Expanded(child: OnBoardingPageView(pageController: pageController)),
            DotsIndicator(
              dotsCount: 2,
              decorator: DotsDecorator(
                activeColor: AppColors.green37,
                color: currentPage == 1 ? AppColors.green37 : AppColors.green57,
              ),
            ),
            currentPage == 1
                ? Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: 20.h,
                      horizontal: 20.w,
                    ),
                    child: AppTextButton(
                      buttonText: 'ابدأ الان',
                      textStyle: TextStyles.font16whiteBold,
                      onPressed: () {
                        SharedPrefHelper.setData(
                          AppKeys.isOnBoardingSeen,
                          true,
                        );
                        context.pushReplacementNamed(Routes.loginScreen);
                      },
                    ),
                  )
                : verticalSpace(90),
          ],
        ),
      ),
    );
  }
}
