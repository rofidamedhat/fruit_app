import 'package:flutter/material.dart';
import 'package:svg_flutter/svg.dart';
import 'package:tharwat_fruits_hub/core/const/app_images.dart';
import 'package:tharwat_fruits_hub/core/const/app_keys.dart';
import 'package:tharwat_fruits_hub/core/helper/navigation.dart';
import 'package:tharwat_fruits_hub/core/helper/shared_pref_helper.dart';
import 'package:tharwat_fruits_hub/core/routes/routes.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    excuteNavigationToonBoardingOrLogin();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [SvgPicture.asset(Assets.imagesSvgsSplashPlanet)],
          ),
          SvgPicture.asset(Assets.imagesSvgsSplashLogo),
          SvgPicture.asset(Assets.imagesSvgsSplashBottomBar, fit: BoxFit.fill),
        ],
      ),
    );
  }

  void excuteNavigationToonBoardingOrLogin() async {
    bool isonBoardingSeen = await SharedPrefHelper.getBool(
      AppKeys.isOnBoardingSeen,
    );
    isonBoardingSeen
        ? Future.delayed(
            const Duration(seconds: 2),
          ).then((value) => context.pushReplacementNamed(Routes.loginScreen))
        : Future.delayed(const Duration(seconds: 2)).then(
            (value) => context.pushReplacementNamed(Routes.onBoardingScreen),
          );
  }
}
