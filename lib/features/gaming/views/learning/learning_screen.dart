import 'dart:async';
import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:showcaseview/showcaseview.dart';
import 'package:sign_lang_game/config/app_dimensions.dart';
import 'package:sign_lang_game/config/constants.dart';
import 'package:sign_lang_game/config/strings.dart';
import 'package:sign_lang_game/config/theme/gen/assets.gen.dart';
import 'package:sign_lang_game/core/data/entities/learning.dart';
import 'package:sign_lang_game/core/data/entities/level.dart';
import 'package:sign_lang_game/core/data/entities/playlist.dart';
import 'package:sign_lang_game/core/data/entities/stage.dart';
import 'package:sign_lang_game/core/presentation/app_texts.dart';
import 'package:sign_lang_game/core/presentation/main_button.dart';
import 'package:sign_lang_game/features/gaming/bloc/gaming_bloc.dart';
import 'package:sign_lang_game/features/levels/bloc/levels_bloc.dart';
import 'package:sign_lang_game/features/routes/app_router.dart';

import '../../../../../../config/colors.dart';
import '../../../../../../core/presentation/layers_background_widget.dart';
import '../../../../../../core/presentation/shapes.dart';

@RoutePage()
class LearningScreen extends StatefulWidget {

  final int? levelID;
  final int? stageID;


  const LearningScreen({
    @QueryParam('levelID') int? levelId,
    @QueryParam('stageID') int? stageId,
    super.key,}):levelID = levelId ?? 0, stageID = stageId ?? 0;



  @override
  LearningScreenState createState() => LearningScreenState();
}

class LearningScreenState extends State<LearningScreen> with SingleTickerProviderStateMixin {

   SharedPreferences preferences = GetIt.instance();


  @override
  void initState()  {
    super.initState();
    BlocProvider.of<GamingBloc>(context).add(GetStagesByNumberEvent(stageNo: widget.stageID));

  }


  String screenTitle = 'Play';
  GlobalKey _showCaseKey = GlobalKey();


   @override
  Widget build(BuildContext context) {
    return
      Scaffold(
          backgroundColor: colorPrimary,
          appBar: AppBar(
            title: Text(screenTitle),
            leading: Container(margin: EdgeInsets.all(8),
              decoration: BoxDecoration(color: Color(0xFF6CCE83), borderRadius: BorderRadius.circular(30)),
              child: IconButton(padding: EdgeInsets.zero,
                icon: Icon(Icons.arrow_back, color: Colors.white, ),
                onPressed: () => Navigator.of(context).pop(),
              ),
            ),


          ),
          body:



          ShowCaseWidget(
              builder: (context) {
                return

                  Stack(
                    alignment: Alignment.center,
                    children: [

                      const LayersBackgroundWidget(),

                      SafeArea(child: _pageBody(),)
                    ],);

              })
      );

  }



  List<LevelEntity> levelList = [];
  StageEntity? currentStage ;
  LearningEntity? currentLearningObject ;

  _pageBody(){


    return
      BlocConsumer<GamingBloc , GamingState>(
        listener: (context, gState) async {
          if (gState is StageDetailsLoadedFromDb) {
            currentStage = gState.stageEntity;
            currentLearningObject = gState.stageEntity.learningStage;
            screenTitle = currentStage!.learningStage!.learningDesc!;
            setState(() {});


            var screenHasOpen = preferences.getBool(learningOpened) ?? false;
            if(!screenHasOpen){
              Timer(const Duration(seconds: 2), () {
                WidgetsBinding.instance.addPostFrameCallback((_) => ShowCaseWidget.of(context).startShowCase([_showCaseKey]));
                setState(() {});
              });

            }
          }
        },
        builder: (context, state) {
          return
            currentStage==null ? Container() :
            Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [

                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
                    width: AppDimensions.getHeight(context, 20),
                    height: AppDimensions.getHeight(context, 20),
                    decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), color:  Colors.white),
                    child: Center(child: AppText(text: currentLearningObject!.learningName, size: 45, fontType: 2, color: Colors.black,)),
                  ),

                  SizedBox(height: AppDimensions.getHeight(context, 10),),

                  Flexible(
                    child:
                    Container(
                      padding: EdgeInsets.all(10),
                      margin: const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
                      width: AppDimensions.getWidth(context, 80),
                      decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), color:  Colors.white),
                      child: Center(child: Image.asset(currentLearningObject!.learningImg!)
                      ),
                    )
                  ),

                  SizedBox(height: AppDimensions.getHeight(context, 10),),



                  Showcase.withWidget(
                    key: _showCaseKey,
                    height: AppDimensions.getHeight(context, 30),
                    width: AppDimensions.getWidth(context, 100),
                    tooltipPosition: TooltipPosition.bottom ,
                    targetShapeBorder: CircleBorder(),
                    onTargetClick: () {
                      preferences.setBool(learningOpened, true);
                      _goToNextStage();
                    },
                    disposeOnTap: true,
                    blurValue: 5,
                    container: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.max,
                      children: <Widget>[
                        Container(
                          margin: EdgeInsets.symmetric(horizontal: 20),
                          padding: EdgeInsets.all(5),
                          width: 128, height: 200,
                          child: Image.asset(ProjectAssets.img.guidArrow1.path),
                        ),
                        AppText(text: "click here", color: Colors.white,)
                      ],
                    ),
                    child:
                  Container(
                    alignment: Alignment.center,
                    width: AppDimensions.getWidth(context, 50),
                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                    child:
                    MainButton(
                      text: Strings.next.tr(),
                      color: colorButton,
                      borderColor: Colors.indigo,
                      suffixWidget: Icon(Icons.navigate_next,  size: 30, color: Colors.white,),
                      onTap: () { // UpdateStageEvent
                        _goToNextStage();
                      },
                    ),
                  ),
                  )


                ]
            );
        },
      );

  }



  _goToNextStage(){
    var nextStageNo = currentStage!.stageNo! + 1;

    currentStage!.isDoneFlag = 1;
    currentStage!.starsGrade = 1;
    BlocProvider.of<GamingBloc>(context).add(UpdateDoneLearningStageEvent(entity: currentStage!));

    if(nextStageNo!= 6 && nextStageNo != 12 &&
       nextStageNo != 18 && nextStageNo != 25 &&
       nextStageNo != 30 && nextStageNo != 36 &&
       nextStageNo != 106 && nextStageNo != 112){

      context.router.popAndPush(LearningRoute(stageId: nextStageNo , levelId: currentStage!.levelId!));
    }
    else {
      context.router.popAndPush(PlayingRoute(stageId: nextStageNo , levelId: currentStage!.levelId!));
      // go to Quiz
    }

    BlocProvider.of<LevelsBloc>(context).add(LevelsScreenStarted());
    BlocProvider.of<LevelsBloc>(context).add(GetStagesByLevelEvent(level_id: currentStage!.levelId!));
  }


}
