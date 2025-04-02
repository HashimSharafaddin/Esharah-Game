import 'dart:async';
import 'dart:math';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:showcaseview/showcaseview.dart';
import 'package:sign_lang_game/config/common_themes.dart';
import 'package:sign_lang_game/config/constants.dart';
import 'package:sign_lang_game/config/strings.dart';
import 'package:sign_lang_game/core/data/entities/question_options.dart';
import 'package:sign_lang_game/core/data/entities/questions.dart';
import 'package:sign_lang_game/features/gaming/views/playing/widget/wrong_answer_dialog.dart';
import '../../../../../../../config/app_dimensions.dart';
import '../../../../../../../core/presentation/app_texts.dart';
import 'package:sign_lang_game/features/gaming/bloc/gaming_bloc.dart';

import 'package:sign_lang_game/config/theme/gen/assets.gen.dart';


class QuestionWithOptionsScreen extends StatefulWidget {

  final QuestionEntity questionEntity;
   QuestionWithOptionsScreen({super.key, required this.questionEntity});

  @override
  QuestionWithOptionsScreenState createState() => QuestionWithOptionsScreenState();
}

class QuestionWithOptionsScreenState extends State<QuestionWithOptionsScreen> with SingleTickerProviderStateMixin {

   SharedPreferences preferences = GetIt.instance();
   final Map<int, Color> _optionColors = {};

   late AnimationController _animationController;
   late Animation<double> _shakeAnimation;
   int? _shakingIndex;

   GlobalKey _showCaseKey = GlobalKey();

   @override
  void initState()  {
    super.initState();
    if(widget.questionEntity.questionNo != 101 && widget.questionEntity.optionsList!.isNotEmpty){
      widget.questionEntity.optionsList!.shuffle(Random()); // Shuffle the list randomly
    }

    var screenHasOpen = preferences.getBool(quesWithOptionsOpened) ?? false;
    if(!screenHasOpen){
      Timer(const Duration(milliseconds: 500), () {
        WidgetsBinding.instance.addPostFrameCallback((_) {
            ShowCaseWidget.of(context).startShowCase([_showCaseKey]);
        });
        setState(() {});
      });
    }

    for (int i = 0; i < widget.questionEntity.optionsList!.length; i++) {
      _optionColors[i] = Colors.yellowAccent.shade100;
    }

    // Initialize the shake animation
    _animationController = AnimationController(vsync: this, duration: const Duration(milliseconds: 600),);
    _shakeAnimation = Tween<double>(begin: 0, end: 15)
        .chain(CurveTween(curve: Curves.elasticInOut))
        .animate(_animationController);

   }

   @override
  void dispose() {
    super.dispose();
    _animationController.dispose();
   }

  @override
  Widget build(BuildContext context) {
    return Container(
          padding: const EdgeInsets.all(10),
          child:
          Stack(
            children: [

              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    width: AppDimensions.getWidth(context, 80),
                    height: AppDimensions.getWidth(context, 80),
                    decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), color: Colors.white),
                    child:


                    Center(
                        child:
                        widget.questionEntity.questionType! == optionsQuestionTypeOne ?
                        AppText(text: widget.questionEntity.questionDesc, size: 50, fontType: 2, color: Colors.black,) :
                        Image.asset(widget.questionEntity.questionImg!)
                    ),
                  ),


                  SizedBox(height: AppDimensions.getHeight(context, 10),),

                  Flexible(
                    child: GridView.count(
                      crossAxisCount: 2,
                      crossAxisSpacing: AppDimensions.getWidth(context, 10),
                      mainAxisSpacing: AppDimensions.getHeight(context, 3),
                      shrinkWrap: true,
                      padding: EdgeInsets.symmetric(horizontal: AppDimensions.getWidth(context, 16)),
                      children: getOptionsGrid(widget.questionEntity.optionsList!),
                    ),
                  ),
                ],
              ),
              Column(
                mainAxisSize: MainAxisSize.max,
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children:[

                  SizedBox(height: AppDimensions.getWidth(context, 58),),

                  AppText(text: Strings.lblWhatSign.tr(), size: 18, fontType: 2, color: Colors.black,),

                  SizedBox(
                      width: 93 ,
                      height: 144 ,
                      child: Image.asset(ProjectAssets.img.imgKidThink.path)),
                ]
              ),
            ],
          )
      );
  }


   List<Widget> getOptionsGrid(List<QuestionOptionsEntity> list){
     return List.generate(list.length, (index) {

       return
       list[index].optionValue!.trim() == widget.questionEntity.correctValue!.trim()?

       Showcase.withWidget(
         key: _showCaseKey,
         height: AppDimensions.getHeight(context, 30),
         width: AppDimensions.getWidth(context, 100),
         tooltipPosition: TooltipPosition.top ,
         onTargetClick: () {
           preferences.setBool(quesWithOptionsOpened, true);
         },
         disposeOnTap: true,
         blurValue: 4,
         container: Row(
           crossAxisAlignment: CrossAxisAlignment.center,
           mainAxisAlignment: MainAxisAlignment.start,
           mainAxisSize: MainAxisSize.max,
           children: [

             Container(
               margin: EdgeInsets.symmetric(horizontal: 20),
               padding: EdgeInsets.all(5),
               width: 128, height: 200,
               child: Image.asset(ProjectAssets.img.guidArrow1.path),
             ),
           ],
         ),
         child:  _singleOptionWidget(list[index], index),
       ):


       _singleOptionWidget(list[index], index);
     });
   }



   int wrongCount = 0;

   Color optionColor = Colors.yellowAccent.shade100;
   _singleOptionWidget(QuestionOptionsEntity entity, int index){
     bool isShaking = _shakingIndex == index;
     return
       AnimatedBuilder(
           animation: _shakeAnimation,
           builder: (context, child) {
             double offset = isShaking ? _shakeAnimation.value : 0;
             return Transform.translate(
               offset: Offset(offset, 0),
               child: child,
             );
             },
           child: InkWell(
             borderRadius: BorderRadius.circular(10),
             onTap: () {

               setState(() {

                 if (entity.optionValue == widget.questionEntity.correctValue) {
                   widget.questionEntity.starsGrade = 1;
                   _optionColors[index] = Colors.green;
                   Timer(const Duration(seconds: 1), () {
                     _optionColors[index] = Colors.yellowAccent.shade100;
                     BlocProvider.of<GamingBloc>(context).add(UpdateDoneQuestionEvent(entity: widget.questionEntity));
                   });
                 }


                 else { // Wrong Option


                   _optionColors[index] = Colors.red;
                   _shakingIndex = index; // Set the index for shaking
                   _animationController.forward(from: 0).then((_) {
                     setState(() {
                       _shakingIndex = null; // Reset after animation
                       _optionColors[index] = Colors.yellowAccent.shade100;
                     });
                     _checkWrongAnswerCount();
                   });

                 }
          });
          },
             child: Container(
               padding: const EdgeInsets.all(10),
               decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), color: _optionColors[index], boxShadow: getShadow2()),
               child:
               Center(
                   child:
                   widget.questionEntity.questionType! == optionsQuestionTypeOne ?
                   Image.asset(entity.optionImg!) :
                   AppText(text: entity.optionValue, size: 18, fontType: 2, color: Colors.black,)
               ),

             ),
           )
       );
   }


   _checkWrongAnswerCount(){
     wrongCount++;
     if(wrongCount==2){
       showDialog(
         context: context,
         barrierDismissible: false,
         builder: (BuildContext context) {
           return WrongAnswerDialog(
               onRetryClick: () {
                 Navigator.pop(context);

                 if(widget.questionEntity.questionNo != 101 && widget.questionEntity.optionsList!.isNotEmpty){
                   widget.questionEntity.optionsList!.shuffle(Random()); // Shuffle the list randomly
                 }

                 setState(() {});
               }
           );
         },
       );

       wrongCount = 0;

     }



   }

}
