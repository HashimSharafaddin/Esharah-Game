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
import 'package:sign_lang_game/core/data/entities/questions.dart';
import 'package:sign_lang_game/core/data/entities/quiz.dart';
import 'package:sign_lang_game/core/data/entities/stage.dart';
import 'package:sign_lang_game/core/presentation/main_button.dart';
import 'package:sign_lang_game/features/gaming/bloc/gaming_bloc.dart';
import 'package:sign_lang_game/features/gaming/views/playing/questionWithInput/question_with_input_Screen.dart';
import 'package:sign_lang_game/features/gaming/views/playing/questionsWithOp//question_with_options_screen.dart';
import 'package:sign_lang_game/features/gaming/views/playing/signMotionScrn/screen/sign_motion_question_Screen.dart';
import 'package:sign_lang_game/features/gaming/views/playing/widget/success_quiz_dialog.dart';
import 'package:sign_lang_game/features/levels/bloc/levels_bloc.dart';
import 'package:sign_lang_game/features/routes/app_router.dart';
import '../../../../../../../../config/colors.dart';
import '../../../../../../../config/strings.dart';
import '../../../../../../../core/presentation/layers_background_widget.dart';

@RoutePage()
class PlayingScreen extends StatefulWidget {

  final int? levelID;
  final int? stageID;

  const PlayingScreen({
    @QueryParam('levelID') int? levelId,
    @QueryParam('stageID') int? stageId,
    super.key,}):levelID = levelId ?? 0, stageID = stageId ?? 0;

  @override
  PlayingScreenState createState() => PlayingScreenState();

}

class PlayingScreenState extends State<PlayingScreen> with SingleTickerProviderStateMixin {
  SharedPreferences preferences = GetIt.instance();

  @override
  void initState()  {
    super.initState();
    BlocProvider.of<GamingBloc>(context).add(GetQuizQuestionsEvent(stageNo: widget.stageID, levelNo: widget.levelID));
  }


   String screenTitle = '';

  @override
  Widget build(BuildContext context) {
    return
      Scaffold(

          backgroundColor: colorPrimary,
          appBar: AppBar(
            title: Text(screenTitle),
            leading: Container(margin: const EdgeInsets.all(8),
              decoration: BoxDecoration(color: const Color(0xFF6CCE83), borderRadius: BorderRadius.circular(30)),
              child: IconButton(padding: EdgeInsets.zero,
                icon: const Icon(Icons.arrow_back, color: Colors.white, ),
                onPressed: () => Navigator.of(context).pop(),
              ),
            ),
          ),

          body:
          ShowCaseWidget(builder: (context) {
            return
              SafeArea(
                  child:
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      const LayersBackgroundWidget(),
                      Container(
                          alignment: Alignment.center,
                          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                          width: double.infinity,
                          child: _pageBody()
                      ),
                    ],
                  )

              );
          })



      );

  }




  StageEntity? currentStage ;
  QuizEntity? _quizEntity ;
  bool isQuizDone = false;

  _pageBody(){


    return
      BlocConsumer<GamingBloc , GamingState>(
        listener: (context, gState) async {
          if (gState is QuizDetailsLoadedFromDb) {
            debugPrint("PlayScrn QuizDetailsLoadedFromDb");
            currentStage = gState.stageEntity;
            _quizEntity = gState.quizEntity;
            screenTitle = _quizEntity!.quizName!;
            _checkIfQuizIsDone();
            setState(() {});
          }

          if(gState is SignMotionSuccessState){
            BlocProvider.of<GamingBloc>(context).add(UpdateDoneQuestionEvent(entity: gState.questionEntity));
          }

          },
        builder: (context, state) {
          return _quizEntity == null ? Container() :
            Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [

                  Expanded( child: getQuestionWidget()),

                  SizedBox(height: 10,),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [

                      Flexible(flex:2,child: Container(),),

                      Flexible(flex: 2, child: _indicators(),),

                      Flexible(flex: 2,
                        child:
                        isQuizDone?
                        MainButton(
                          text: Strings.next.tr(),
                          borderColor: Colors.indigo,
                          color: colorButton,
                          suffixWidget: Icon(Icons.navigate_next,  size: 30, color: Colors.white,),
                          onTap: () { // UpdateStageEvent
                            _goToNextStage();
                          },
                        ): Container() ,
                      ),
                    ],
                  )

                ]
            );
        },
      );

  }


  QuestionEntity? currentQuestion;
  int selectedIndex = 0;

  Widget getQuestionWidget(){
    if(_quizEntity!.questionsOfQuizList!.isEmpty){return Container(); }

    _quizEntity!.questionsOfQuizList!.sort((a, b) => a.questionNo!.compareTo(b.questionNo!));

    QuestionEntity currQuestion =
    _quizEntity!.questionsOfQuizList!.firstWhere((q) => q.isDoneFlag == 0 && q.isOpenFlag == 1,
        orElse: () => _quizEntity!.questionsOfQuizList!.first);


   if(currentQuestion==null || currQuestion.isDoneFlag==0){
     selectedIndex = _quizEntity!.questionsOfQuizList!.indexOf(currQuestion);
     currentQuestion = currQuestion;
   }
   else {
     if(selectedIndex +1 < _quizEntity!.questionsOfQuizList!.length){
       selectedIndex++;
       currentQuestion = _quizEntity!.questionsOfQuizList![selectedIndex];
     }

     else if(currQuestion ==  _quizEntity!.questionsOfQuizList!.last){
       selectedIndex = _quizEntity!.questionsOfQuizList!.indexOf(currQuestion);
       currentQuestion= currQuestion;
     }
   }

   return
      currentQuestion!.questionType! < signMotionQuestionType1 ?
      QuestionWithOptionsScreen(questionEntity: currentQuestion!) :
      (currentQuestion!.questionType! == inputQuestionType ? QuestionWithInputScreen(questionEntity: currentQuestion!) :
      SignMotionQuestionScreen(questionEntity: currentQuestion!) );
 }


  _indicators(){
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
      child: Row(
         crossAxisAlignment: CrossAxisAlignment.center,
         mainAxisAlignment: MainAxisAlignment.center,
         children:
         List.generate(_quizEntity!.questionsOfQuizList!.length,
                 (index) => buildIndicator(index == selectedIndex, _quizEntity!.questionsOfQuizList![index].isDoneFlag==1)
         ),
       ),
     );
   }


   Widget buildIndicator (bool isSelected, bool isDone){
     return Padding(
       padding: const EdgeInsets.symmetric(horizontal: 5),
       child: Container(
         height: isSelected ?20 :15,
         width: isSelected  ?20 :15,
         decoration: BoxDecoration(
           borderRadius: BorderRadius.circular(15),
           color: isSelected ? colorButton : (isDone? Colors.green : textColor2),
         ),
       ),
     );
   }


   _goToNextStage(){
     if(!isQuizDone) return;

     if(currentStage!.isLastStage!){
       context.router.popUntilRouteWithName('LevelsRoute');
     }
     else {
       var nextStageNo = currentStage!.stageNo! + 1;
       context.router.popAndPush(LearningRoute(stageId: nextStageNo , levelId: currentStage!.levelId!));
     }

   }


   _checkIfQuizIsDone(){
     isQuizDone = _quizEntity!.questionsOfQuizList!.every((question) => question.isDoneFlag == 1);

     if(isQuizDone){
       if(currentStage!.isDoneFlag==0){
         QuizEntity qEntity = currentStage!.quizStage!;
         BlocProvider.of<GamingBloc>(context).add(UpdateDoneQuizEvent(entity: qEntity));

         currentStage!.starsGrade = 3;
         BlocProvider.of<GamingBloc>(context).add(UpdateDoneStageEvent(entity: currentStage!));

         if(currentStage!.isLastStage!) BlocProvider.of<GamingBloc>(context).add(UpdateNextLevelEvent(currentLevelId: currentStage!.levelId!));
         BlocProvider.of<LevelsBloc>(context).add(LevelsScreenStarted());
         BlocProvider.of<LevelsBloc>(context).add(GetStagesByLevelEvent(level_id: currentStage!.levelId!));
       }


       if(selectedIndex +1 ==  _quizEntity!.questionsOfQuizList!.length){
         showDialog(
           context: context,
           barrierDismissible: false,
           builder: (BuildContext context) {
             return SuccessQuizDialog(
                 entity: currentStage!,
                 onNextClick: () {
                   Navigator.pop(context);
                   _goToNextStage();
                 }
             );
           },
         );
       }

     }
   }



   _openMotionCamera(){

   }
}
