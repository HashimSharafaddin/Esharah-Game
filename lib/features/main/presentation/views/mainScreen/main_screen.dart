import 'dart:async';
import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sign_lang_game/core/data/entities/playlist.dart';
import 'package:sign_lang_game/features/routes/app_router.dart';

import '../../../../../config/colors.dart';
import '../../../../../config/strings.dart';
import '../../../../../core/presentation/main_button.dart';
import '../../../../levels/bloc/levels_bloc.dart';


@RoutePage()
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  MainScreenState createState() => MainScreenState();
}

class MainScreenState extends State<MainScreen> with SingleTickerProviderStateMixin {

   SharedPreferences preferences = GetIt.instance();


  @override
  void initState()  {
    super.initState();

  }



  @override
  Widget build(BuildContext context) {

    return
      Scaffold(
        backgroundColor: colorPrimary,
          body:
           Container(
              // height: MediaQuery.of(context).size.height,
              // width: double.infinity,
              child:
              Center(
                child:

              Padding(
                padding: EdgeInsets.symmetric(horizontal: 30),
                child:

                MainButton(

                  text: Strings.go.tr(),
                  onTap: () async{
                    preferences.setBool('isFirstLogin', false);
                    context.router.replaceAll([const LevelsRoute()]);
                    },
                )
              ),
            ),
            ),


      );

  }



}
