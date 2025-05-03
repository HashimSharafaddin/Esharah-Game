

import 'dart:async';
import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sign_lang_game/config/app_dimensions.dart';
import 'package:sign_lang_game/config/strings.dart';
import 'package:sign_lang_game/core/data/entities/level.dart';
 import 'package:sign_lang_game/core/presentation/app_texts.dart';
import 'package:sign_lang_game/features/levels/bloc/levels_bloc.dart';
import 'package:sign_lang_game/features/routes/app_router.dart';

import '../../../../../config/colors.dart';
import '../../../../../config/constants.dart';
import '../../../../../config/theme/gen/assets.gen.dart';
import '../../../../../core/presentation/layers_background_widget.dart';
import '../../../../../core/presentation/main_button.dart';
import 'package:showcaseview/showcaseview.dart';


@RoutePage()
class LevelsScreen extends StatefulWidget {
  const LevelsScreen({super.key});


  @override
  LevelsScreenState createState() => LevelsScreenState();
}

class LevelsScreenState extends State<LevelsScreen> with SingleTickerProviderStateMixin {

   SharedPreferences preferences = GetIt.instance();
   final GlobalKey _showCaseKey = GlobalKey();
   String uName = "";


   @override
  void initState()  {
    super.initState();
    uName = preferences.getString(userName) ?? "";
    BlocProvider.of<LevelsBloc>(context).add(LevelsScreenStarted());
  }


  @override
  Widget build(BuildContext context) {
    return
      Scaffold(
        backgroundColor: colorPrimary,
        body:
        SafeArea(
          child:
          ShowCaseWidget(
            builder: (context) {
              return
                Stack(
                  children: [

                     LayersBackgroundWidget(),

                    // BubblesBackground(numberOfBubbles: 20), // The background

                    Container(
                        alignment: Alignment.center,
                        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                        width: double.infinity,
                        child: _pageBody()
                    ),
                  ],
                );
            }
            ),
        )
      );
  }


  List<LevelEntity> levelList = [];

  _pageBody(){
    return
      BlocConsumer<LevelsBloc , LevelsState>(
        listener: (context, lvlState) async {
          if (lvlState is LevelsLoadedFromDb) {
            levelList.clear();
            levelList.addAll(lvlState.lvlList);
            setState(() {});
            var screenHasOpen = preferences.getBool(levelsOpened) ?? false;
            if(!screenHasOpen) WidgetsBinding.instance.addPostFrameCallback((_) => ShowCaseWidget.of(context).startShowCase([_showCaseKey]));

          }
        },
        builder: (context, state) {

          return
            Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [

                  Padding(
                    padding: EdgeInsets.symmetric(horizontal:  10, vertical: 3),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [


                        AppText(text: '${Strings.welcomeBack.tr()} \n $uName' , color: Colors.black, size: 25,),

                        SizedBox(width: 10,),

                        Container(
                          margin: EdgeInsets.symmetric(horizontal: 20, vertical: 5),
                          padding: EdgeInsets.all(5),
                          width: 120, height: 190,
                          child: Image.asset(ProjectAssets.img.imgGirlSetting.path),
                        ),
                      ],
                    ),
                  ),


                  Flexible(
                    child: ListView.builder(
                      itemCount: levelList.length,
                      shrinkWrap: true,
                      padding: const EdgeInsets.symmetric(vertical: 1.5),
                      scrollDirection: Axis.vertical,
                      itemBuilder: (context, index) {
                        return
                          index == 0 ?
                          Showcase.withWidget(
                            key: _showCaseKey,
                            height: AppDimensions.getHeight(context, 30),
                            width: AppDimensions.getWidth(context, 100),
                            tooltipPosition: TooltipPosition.top ,
                            onTargetClick: () {
                              if(levelList[index].isOpenFlag == 1){ context.pushRoute(StageListRoute(levelId: levelList[index].id!)); }
                              preferences.setBool(levelsOpened, true);

                              },
                            disposeOnTap: true,
                            blurValue: 5,
                            container: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.start,
                              mainAxisSize: MainAxisSize.max,
                              children: <Widget>[



                                Container(
                                  margin: EdgeInsets.symmetric(horizontal: 20),
                                  padding: EdgeInsets.all(5),
                                  width: 128, height: 200,
                                  child: Image.asset(ProjectAssets.img.guidArrow1.path),
                                ),



                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [


                                    AppText(text: Strings.clickHere.tr(), color: Colors.white,),

                                    Container(
                                      margin: EdgeInsets.symmetric(horizontal: 20),
                                      padding: EdgeInsets.all(5),
                                      width: 85, height: 133,
                                      child: Image.asset(ProjectAssets.img.kidHi.path),
                                    ),


                                  ],
                                ),

                              ],
                            ),
                            child: _levelWidget(levelList[index]),
                          ):
                          _levelWidget(levelList[index]);
                        },

                    ),
                  ),



                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        margin: EdgeInsets.symmetric(horizontal: 20, vertical: 5),
                        padding: EdgeInsets.all(5),
                        width: 171, height: 130,
                        child: Image.asset(ProjectAssets.img.icKidSplash.path),
                      ),
                    ],
                  ),


                  Align(
                    alignment: AlignmentDirectional(0, 0),
                    child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                        child:
                        MainButton(
                          text: 'خروج',
                          color: Colors.redAccent,
                          borderColor: Colors.indigo,
                          suffixWidget: Icon(Icons.logout,  size: 30, color: Colors.white,),
                          onTap: () {
                            SystemNavigator.pop();
                            // context.router.popUntilRouteWithName('LevelsRoute');
                          },
                        )
                    ),
                  ),

                ]
            );
        },
      );

  }



  _levelWidget(LevelEntity entity){
    return
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: entity.isOpenFlag == 0 ? colorGreyLight :
              // (entity.isOpenFlag == 1 && entity.isCurrentFlag == 0 ?  colorSuccess : Colors.white)
              (entity.isOpenFlag == 1   ?  colorSuccess : Colors.white)
          ),
          margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          width: double.infinity,
          child:
          InkWell(
            onTap: () {
              if(entity.isOpenFlag == 1){ context.pushRoute(StageListRoute(levelId: entity.id!)); }
              },

            child:
            Column(
              children: [
                Row(
                  children: [
                    Stack(
                          children: [

                            Container(
                              // padding: EdgeInsets.all(5),
                              margin: const EdgeInsets.symmetric(horizontal: 10),
                              width: AppDimensions.getWidth(context, 15),
                              height: AppDimensions.getWidth(context, 15),
                              decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), color:  Colors.white),
                              child: Center(child: Image.asset(entity.levelImg!)
                              ),
                            ),

                            entity.isOpenFlag == 0? getLockedLevelImage(): Container()
                          ],
                        ),



                        Text(entity.levelName ?? '' , style: TextStyle(color: Colors.black, fontSize: 18),),
                        SizedBox(width: 5,),

                        Text(' ${entity.getDoneStagesCount()} / ${entity.stagesEntityList!.length} ' , style: TextStyle(color: Colors.black87),),

                      ],
                    ),

                    SizedBox(height: 5,),

                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      child: LinearProgressIndicator(
                        borderRadius: BorderRadius.circular(5),
                        minHeight: 10,
                        backgroundColor: Colors.white,
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.blue),
                        value: entity.stagesEntityList!.length == 0? 0 : (entity.getDoneStagesCount() / entity.stagesEntityList!.length).clamp(0.0, 1.0),
                      ),
                    )
                  ],
                ),
              )

        );
  }


  Widget getLockedLevelImage(){
    return Container(
        // padding: EdgeInsets.all(5),
        margin: const EdgeInsets.symmetric(horizontal: 10),
        width: AppDimensions.getWidth(context, 15),
        height: AppDimensions.getWidth(context, 15),
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), color: Colors.grey.withOpacity(0.5)),

      child: Image.asset(ProjectAssets.img.icLock.path,height: 25, width: 25,)


      // child: Icon(Icons.lock_outlined, color: Colors.black, size: 35,)
    );
  }

}
