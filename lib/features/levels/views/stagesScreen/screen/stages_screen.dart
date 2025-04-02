import 'dart:async';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rating/flutter_rating.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:showcaseview/showcaseview.dart';
import 'package:sign_lang_game/config/constants.dart';
import 'package:sign_lang_game/config/theme/gen/assets.gen.dart';
import 'package:sign_lang_game/core/data/entities/level.dart';
import 'package:sign_lang_game/core/data/entities/playlist.dart';
import 'package:sign_lang_game/core/data/entities/stage.dart';
import 'package:sign_lang_game/features/routes/app_router.dart';

import '../../../../../config/app_dimensions.dart';
import '../../../../../config/colors.dart';
import '../../../../../core/presentation/app_texts.dart';
import '../../../../../core/presentation/layers_background_widget.dart';
import '../../../../../core/presentation/shapes.dart';
import '../../../bloc/levels_bloc.dart';
import '../widget/stage_item_widget.dart';

@RoutePage()
class StageListScreen extends StatefulWidget {

  final int? levelID;

  const StageListScreen({@QueryParam('levelID') int? levelId, super.key,})  :levelID = levelId ?? 0;

  @override
  StageListScreenState createState() => StageListScreenState();
}

class StageListScreenState extends State<StageListScreen> with SingleTickerProviderStateMixin {

  SharedPreferences preferences = GetIt.instance();

  @override
  void initState()  {
    super.initState();
    BlocProvider.of<LevelsBloc>(context).add(GetStagesByLevelEvent(level_id: widget.levelID));
  }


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

                        SafeArea(child:
                        Container(
                            alignment: Alignment.center,
                            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                            width: double.infinity,
                            child: _pageBody())
                        )
                      ]
                  );
              })
      );
  }


  GlobalKey _one = GlobalKey();
  GlobalKey _two = GlobalKey();
  GlobalKey _three = GlobalKey();


  String screenTitle = '';

  List<StageEntity> stagesList = [];
  LevelEntity? levelEntity;

  _pageBody(){


    return
      BlocConsumer<LevelsBloc , LevelsState>(
        listener: (context, lvlState) async {
          if (lvlState is LevelAndStagesLoadedFromDb) {
            levelEntity = lvlState.levelEntity;
            stagesList.clear();
            stagesList.addAll(lvlState.levelEntity.stagesEntityList!);
            screenTitle = levelEntity!.levelName ?? '';
            setState(() {});
            var screenHasOpen = preferences.getBool(stagesOpened) ?? false;
            if(!screenHasOpen){
              // Timer(const Duration(seconds: 2), () {
                WidgetsBinding.instance.addPostFrameCallback((_) => ShowCaseWidget.of(context).startShowCase([_one]));
              // });
            }

          }
        },
        builder: (context, state) {


          return
            Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [


                  const SizedBox(height: 5,),


                  Flexible(

                    child: GridView.count(
                      crossAxisCount: 3,
                      crossAxisSpacing: AppDimensions.getWidth(context, 1),
                      mainAxisSpacing: AppDimensions.getHeight(context, 1),
                      shrinkWrap: true,
                      padding: EdgeInsets.symmetric(horizontal: 5),
                      children: getGridList(stagesList),
                    ),
                  ),

                ]
            );
        },
      );
  }





  List<Widget> getGridList(List<StageEntity> list){
    return List.generate(list.length, (index) {
      return
        index == 0 ?
        Showcase.withWidget(
          key: _one,
          height: AppDimensions.getHeight(context, 30),
          width: AppDimensions.getWidth(context, 100),
          tooltipPosition: TooltipPosition.bottom ,
          onTargetClick: () {
            if(list[index].isOpenFlag == 1){
              if(list[index].stageType==learningStageType)
                context.pushRoute(LearningRoute(stageId: list[index].stageNo! , levelId: list[index].levelId!));
              else if(list[index].stageType==quizStageType)
                context.pushRoute(PlayingRoute(stageId: list[index].stageNo! , levelId: list[index].levelId!));
            }
            preferences.setBool(stagesOpened, true);
          },
          disposeOnTap: true,
          blurValue: 4,
          container: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.start,
            mainAxisSize: MainAxisSize.max,
            children: [
              SizedBox(width: 20,),
              Container(
                margin: EdgeInsets.symmetric(horizontal: 20),
                padding: EdgeInsets.all(5),
                width: 128, height: 200,
                child: Image.asset(ProjectAssets.img.guidArrow3.path),
              ),
            ],
          ),
          child:  StageItemWidget(entity:list[index]),
        ):
        StageItemWidget(entity:list[index]);
    });
  }



}
