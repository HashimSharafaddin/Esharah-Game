import 'dart:ui';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_rating/flutter_rating.dart';
import 'package:sign_lang_game/core/data/entities/stage.dart';
import 'package:sign_lang_game/core/presentation/app_texts.dart';
import '../../../../../config/colors.dart';
import '../../../../../config/theme/gen/assets.gen.dart';
import '../../../../routes/app_router.dart';


class StageItemWidget extends StatelessWidget {

  final StageEntity entity;


  const StageItemWidget({required this.entity});


  @override
  Widget build(BuildContext context) {
    return
      Container(
        // height: 20,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: entity.isOpenFlag == 0 ? colorGreyLight : (entity.isDoneFlag == 1 ? colorSuccess : Colors.white)
          ),
          margin: const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
          width: double.infinity,
          child:

          InkWell(
            onTap: () {
              if(entity.isOpenFlag == 1){

                if(entity.stageType==learningStageType){
                  context.pushRoute(LearningRoute(stageId: entity.stageNo! , levelId: entity.levelId!));
                }

                else  if(entity.stageType==quizStageType)  {
                context.pushRoute(PlayingRoute(stageId: entity.stageNo! , levelId: entity.levelId!));
                }

              }
            },

         child: Stack(
              alignment: AlignmentDirectional.center,
              children: [
                entity.stageType == learningStageType ? _stageLearningWidget(entity) : _stageQuizWidget(entity),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                  entity.isOpenFlag == 0? getLockedStageImage(): Container(),
                  entity.isDoneFlag == 1? getDoneStageImage(): Container()

                ],),
              ],
            ),

          )

      );

  }






  _stageLearningWidget(StageEntity entity){

    return Padding(
      padding: const EdgeInsets.all(10),
      child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            // Container(
            //     // decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), color: Colors.white),
            //     child: Icon(Icons.gamepad_outlined, color: Colors.red, size: 40,)
            // ),

            SizedBox(height: 5,),

            // Text(entity.learningStage!.learningName ?? '' , style: TextStyle(color: Colors.black, fontSize: 18),),
            AppText(
                text: entity.learningStage!.learningName ?? '' ,
                color: Colors.black,
                size: 30,
              fontType: 2,
            ),

            // SizedBox(height: 5,),

            Expanded(
              child : Container()
            ),


            Expanded(
              child: StarRating(
                allowHalfRating: true,
                rating: entity.isDoneFlag == 0 ? 0 : 1,
                starCount: 1,
              ),
            ),

            SizedBox(height: 5,),


          ],
        ),
    );
  }


  _stageQuizWidget(StageEntity entity){
    return
        Padding(
        padding: const EdgeInsets.all(10),
        child:
        Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
        
            Container(child: Icon(Icons.quiz, color: Colors.red, size: 30,)),
        
        
            SizedBox(height: 5,),


             AppText(
               text: entity.quizStage!.quizName ,
               color: Colors.black,
               size: 18,
               fontType: 2,
             ),
        


        
        
            SizedBox(height: 5,),
        
        

            Expanded(
              child: StarRating(
                allowHalfRating: true,
                rating: entity.starsGrade!,
                starCount: 3,
              ),
            ),
        
        
            SizedBox(height: 5,),
        
        
          ],
        ),

        );
  }


  Widget getLockedStageImage(){
    return Expanded(
      child: Container(
        padding: EdgeInsets.all(20),
          width: double.infinity,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10), 
              color: Colors.grey.withOpacity(0.3),
          ),
          child: Image.asset(ProjectAssets.img.icLock.path,height: 25, width: 25,)
      ),
    );
  }

  Widget getDoneStageImage(){
    return Expanded(
      child: Container(
          width: double.infinity,
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), color: colorSuccess.withOpacity(0.3)),
          child: Icon(Icons.check, color: Colors.white, size: 50,)
      ),
    );
  }


}


class InvertedRect extends CustomClipper<Path> {
  @override
  getClip(Size size) {
    print(size);
    return Path()
      ..addRect(Rect.fromLTWH(0.0, 0.0, size.width, size.height))
      ..addRect(Rect.fromLTWH(100.0, 40.0, 100, 100))
      ..fillType = PathFillType.evenOdd;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => true;
}