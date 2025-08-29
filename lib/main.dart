import 'dart:developer';

import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tharwat_fruits_hub/core/const/app_keys.dart';
import 'package:tharwat_fruits_hub/core/di/dependency_injection.dart';
import 'package:tharwat_fruits_hub/core/helper/app_bloc_observer.dart';
import 'package:tharwat_fruits_hub/core/helper/shared_pref_helper.dart';
import 'package:tharwat_fruits_hub/firebase_options.dart';
import 'package:tharwat_fruits_hub/fruits_app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await EasyLocalization.ensureInitialized();
  Bloc.observer = AppBlocObserver();
  await checkIfLoggedInUser();

  setupGetIt();
  runApp(
    EasyLocalization(
      supportedLocales: [Locale('ar')],
      path: 'assets/translations',
      fallbackLocale: Locale('ar'),
      saveLocale: false,
      child: FruitsApp(),
    ),
  );
}

checkIfLoggedInUser() async {
  String? userId = await SharedPrefHelper.getString(AppKeys.userId);
  final user = FirebaseAuth.instance.currentUser;
  log(userId ?? '');
  if (userId != null &&
      userId.isNotEmpty &&
      user != null &&
      user.uid == userId) {
    isLoginUser = true;
  } else {
    isLoginUser = false;
  }
}

//https://github.com/tharwatsamy/fruits_hub
//https://www.figma.com/design/oWaxzgl17Hgn50ihv1dM8I/FruitHUB-app?node-id=12-11097&t=wkGB0iyRaGW14Gwh-0
//dart run flutter_launcher_icons:generate => generate app icon
// firebase on account rofidamedhat02@gmail.com with name fruit hub
