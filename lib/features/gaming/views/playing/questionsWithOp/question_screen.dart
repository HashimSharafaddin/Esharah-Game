

import 'dart:async';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sign_lang_game/core/data/entities/level.dart';
import 'package:sign_lang_game/core/presentation/main_button.dart';
import 'package:sign_lang_game/features/levels/bloc/levels_bloc.dart';
import '../../../../../../../config/colors.dart';


@RoutePage()
class QuestionScreen extends StatefulWidget {

  final int? levelID;
  final int? stageID;


  const QuestionScreen({
    @QueryParam('levelID') int? levelId,
    @QueryParam('stageID') int? stageId, super.key
  }):levelID = levelId ?? 0, stageID = stageId ?? 0;

  @override
  QuestionScreenState createState() => QuestionScreenState();
}

class QuestionScreenState extends State<QuestionScreen> with SingleTickerProviderStateMixin {

   SharedPreferences preferences = GetIt.instance();


  @override
  void initState()  {
    super.initState();
    BlocProvider.of<LevelsBloc>(context).add(GetStagesByLevelEvent(level_id: widget.levelID));

  }


  final screenTitle = 'Play';

  @override
  Widget build(BuildContext context) {
    return
      Scaffold(

          backgroundColor: colorPrimary,
          appBar: AppBar(
            title: Text(screenTitle, style: TextStyle(fontSize: 18),),
            centerTitle: true,
            elevation: 0,
          ),
        body:

        SafeArea(
          child:
          Stack(
            children: [


              Container(
                alignment: Alignment.center,
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                child: Row(
                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                     crossAxisAlignment: CrossAxisAlignment.center,
                     children: [

                       Flexible(
                         child: MainButton(
                           suffixWidget: Icon(Icons.next_plan_outlined,  size: 30, color: Colors.white,),
                           onTap: () { // UpdateStageEvent
                             // entity.isDoneFlag = 1;
                             // entity.starsGrade = 2;
                             // BlocProvider.of<LevelsBloc>(context).add(UpdateStageEvent(entity: entity));
                             //
                           },

                         ),
                       ),


                       SizedBox(width: 10,),

                       Flexible(
                         child: MainButton(
                           suffixWidget: Icon(Icons.camera_alt_rounded, size: 30, color: Colors.white,),
                           onTap: () { // UpdateStageEvent

                           },

                         ),
                       ),


                       SizedBox(width: 10,),

                       Flexible(
                         child: MainButton(
                           suffixWidget: Icon(Icons.navigate_next,  size: 30, color: Colors.white,),
                           onTap: () { // UpdateStageEvent

                           },
                         ),
                       ),


                     ],

                   ),
              ),



              Container(
                  alignment: Alignment.center,
                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 30),
                  width: double.infinity,
                // child: _pageBody()
              ),



            ],
          )


        )
      );

  }



  List<LevelEntity> levelList = [];

  _pageBody(){


    return
      BlocConsumer<LevelsBloc , LevelsState>(
        listener: (context, lvlState) async {

          if (lvlState is LevelsLoadedFromDb) {
            debugPrint("LevelsLoadedFromDb len : ${lvlState.lvlList.length}");
            levelList.clear();
            levelList.addAll(lvlState.lvlList);
            setState(() {});
          }

        },
        builder: (context, state) {


          return
            Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [




                  SizedBox(height: 5,),





          Flexible(

                    child: ListView.builder(
                  itemCount: levelList.length,
                  shrinkWrap: true,
                  padding: const EdgeInsets.symmetric(vertical: 1.5),
                  scrollDirection: Axis.vertical,
                  itemBuilder: (context, index) {
                    return _levelWidget(levelList[index]);
                    },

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
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: entity.isOpenFlag == 1 ? colorSuccess : colorGreyLight
          ),
          margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          width: double.infinity,
          child:

              InkWell(
                onTap: () {



                },

                child: Column(
                  children: [

                    Row(
                      children: [

                        Stack(
                          children: [

                            Container(
                                margin: EdgeInsets.symmetric(horizontal: 10),
                                width: 50, height: 50,
                                decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), color: Colors.white),
                                child: Icon(Icons.gamepad_outlined, color: Colors.red,)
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
        margin: EdgeInsets.symmetric(horizontal: 10),
        width: 50, height: 50,
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), color: Colors.grey.withOpacity(0.5)),
        child: Icon(Icons.lock_outlined, color: Colors.black, size: 35,)
    );
  }

}
