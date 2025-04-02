import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sign_lang_game/config/colors.dart';
import 'package:sign_lang_game/core/presentation/app/game_app.dart';
import 'injection_container.dart' as di;

void main() async {

  WidgetsFlutterBinding.ensureInitialized();

  await EasyLocalization.ensureInitialized();

  await di.init();


  SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
      statusBarColor: colorPrimary,
      statusBarBrightness: Brightness.dark,
      statusBarIconBrightness: Brightness.dark));

  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp, DeviceOrientation.portraitDown]);


  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('en', 'US'), Locale('ar', 'EG')],
      path: 'assets/translations', // Path to your JSON files
      fallbackLocale:  const Locale('ar', 'EG') ,
      startLocale: const Locale('ar', 'EG'),
      child: GameApp(),
    ),
  );


  // runApp(const GameApp());
}
