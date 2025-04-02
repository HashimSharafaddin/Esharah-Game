import 'dart:async';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sign_lang_game/config/theme/gen/assets.gen.dart';
import 'package:sign_lang_game/core/presentation/layers_background_widget.dart';

import '../../../../../../config/app_dimensions.dart';
import '../../../../../../config/colors.dart';
import '../../../../../../core/presentation/shapes.dart';
import '../../../../../levels/bloc/levels_bloc.dart';
import '../../../../../routes/app_router.dart';


@RoutePage()
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  SplashScreenState createState() => SplashScreenState();
}

class SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {

  SharedPreferences preferences = GetIt.instance();

  @override
  void initState() {
    super.initState();
    var loggedIn = preferences.getBool('isFirstLogin') ?? true;

    Timer(const Duration(seconds: 1), () {
      if(loggedIn){
        BlocProvider.of<LevelsBloc>(context).add(StartPlayingEvent());
        AutoRouter.of(context).replaceAll([const MainRoute()]);
       }
      else {
        AutoRouter.of(context).replaceAll([const LevelsRoute()]);
      }
    });

  }


  @override
  Widget build(BuildContext context) {


    return

      Scaffold(
          backgroundColor: colorPrimary,
          body:
          SafeArea(
              child:
              Stack(
                children: [
                  const LayersBackgroundWidget(),

                  Center(
                    child:

                    Container(
                      padding: EdgeInsets.all(AppDimensions.getWidth(context, 10)),
                      width: AppDimensions.getWidth(context, 100),
                      // height: AppDimensions.getWidth(context, 80),
                      color: colorPrimary,
                      child: Image.asset(ProjectAssets.img.appLogo.path, fit: BoxFit.cover,),
                    ),
                  )





                ],
              )


          )
      );





  }



}
