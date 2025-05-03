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


  late AnimationController _controller;
  late Animation<double> _animation;
  final double _screenWidth = WidgetsBinding.instance.window.physicalSize.width / WidgetsBinding.instance.window.devicePixelRatio;
  final double _widgetWidth = 100.0;

  @override
  void initState() {
    super.initState();

    // _controller = AnimationController(
    //   vsync: this,
    //   duration: Duration(seconds: 5),
    // );
    // _animation = Tween<double>(begin: 0.0, end: _screenWidth - _widgetWidth).animate(_controller);
    //
    // _controller.addListener(() {
    //   setState(() {}); // Rebuild the widget on animation updates
    // });

    // if (_controller.isCompleted) {
    //   _controller.reverse();
    // } else {
    //   _controller.forward();
    // }


    var loggedIn = preferences.getBool('isFirstLogin') ?? true;

    Timer(const Duration(seconds: 1), () {
      if (!mounted) return;

      if(loggedIn){
        BlocProvider.of<LevelsBloc>(context).add(StartPlayingEvent());
        context.router.push(MainRoute());

      }
      else {
         context.router.replace(LevelsRoute());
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

                  LayersBackgroundWidget(),

                  Center(
                    child:
                    Container(
                      padding: EdgeInsets.all(AppDimensions.getWidth(context, 15)),
                      width: AppDimensions.getWidth(context, 100),
                      // color: colorPrimary,
                      child: Image.asset(ProjectAssets.img.appLogo.path, fit: BoxFit.cover,),
                    ),




                  )






                ],
              )



          )
      );





  }



}
