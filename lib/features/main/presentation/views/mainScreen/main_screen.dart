import 'dart:async';
import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sign_lang_game/core/data/entities/playlist.dart';
import 'package:sign_lang_game/core/presentation/custom_input_widget.dart';
import 'package:sign_lang_game/features/routes/app_router.dart';

import '../../../../../config/app_dimensions.dart';
import '../../../../../config/colors.dart';
import '../../../../../config/constants.dart';
import '../../../../../config/strings.dart';
import '../../../../../config/theme/gen/assets.gen.dart';
import '../../../../../core/presentation/layers_background_widget.dart';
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

   final _formKey = GlobalKey<FormState>();
   var uNameTextCtrl = TextEditingController();

   @override
  Widget build(BuildContext context) {
    return
      Scaffold(
        backgroundColor: colorPrimary,
          body:
          Stack(
            alignment: Alignment.center,
            children: [
               LayersBackgroundWidget(),

              SafeArea(
                child:

                SingleChildScrollView(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                  
                    children: [
                  
                      SizedBox(height: AppDimensions.getHeight(context, 3),),
                  
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            margin: EdgeInsets.symmetric(horizontal: 20, vertical: 10 ),
                            padding: EdgeInsets.all(5),
                            width: AppDimensions.getWidth(context, 80),
                            child: Image.asset(ProjectAssets.img.icKidSplash.path),
                          ),
                        ],
                      ),
                  
                      SizedBox(height: AppDimensions.getHeight(context, 5),),
                  
                      Container(
                  
                          height: AppDimensions.getHeight(context, 30),
                          width: AppDimensions.getWidth(context, 85),
                  
                          padding: EdgeInsets.all(10),
                          decoration: BoxDecoration(color: colorButton, borderRadius: BorderRadius.circular(25)),
                          child:
                  
                          Container(
                              padding: EdgeInsets.all(10),
                              decoration: BoxDecoration(color: colorPinkDark, borderRadius: BorderRadius.circular(25)),
                              child:
                              Form(
                                key: _formKey,
                                child:
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                  
                                    CustomInputWidget(
                                      kController: uNameTextCtrl,
                                      hintText: Strings.enterName.tr(),
                                      validator: (value) {
                                        if(value==null || value.isEmpty){
                                          return Strings.enterName.tr();
                                        }
                                        return null;
                                      },
                                    ),
                  
                                    const SizedBox(height: 20,),
                  
                                    MainButton(
                                      color: colorButton,
                                      borderColor: Colors.indigo,
                                      text: Strings.go.tr(),
                                      suffixWidget: Icon(Icons.navigate_next,  size: 30, color: Colors.white,),
                                      onTap: () async {
                                        if(_formKey.currentState!.validate()){
                                          var name = uNameTextCtrl.text;
                                          preferences.setString(userName, name);
                                          preferences.setBool('isFirstLogin', false);

                                          BlocProvider.of<LevelsBloc>(context).add(FirstAppOpenEvent());


                                          context.router.replaceAll([const LevelsRoute()]);
                                        }
                                      },
                                    )
                                  ],
                                ),
                              )
                          ),
                        ),
                  
                    ],
                  
                  ),
                ),
              )



            ],
          )
      );
  }

}
