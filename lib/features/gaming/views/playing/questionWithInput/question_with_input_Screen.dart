import 'dart:async';
import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:showcaseview/showcaseview.dart';
import 'package:sign_lang_game/config/constants.dart';
import 'package:sign_lang_game/config/strings.dart';
import 'package:sign_lang_game/core/presentation/custom_input_widget.dart';
import 'package:sign_lang_game/core/presentation/main_button.dart';
import 'package:sign_lang_game/features/routes/app_router.dart';
import '../../../../../../config/app_dimensions.dart';
import '../../../../../../config/theme/gen/assets.gen.dart';
import '../../../../../../core/data/entities/questions.dart';
import '../../../../../../core/presentation/app_texts.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../bloc/gaming_bloc.dart';
import '../widget/wrong_answer_dialog.dart';


class QuestionWithInputScreen extends StatefulWidget {

  final QuestionEntity questionEntity;

  const QuestionWithInputScreen({super.key, required this.questionEntity});

  @override
  State<QuestionWithInputScreen> createState() => _QuestionWithInputScreenState();
}

class _QuestionWithInputScreenState extends State<QuestionWithInputScreen> {

  SharedPreferences preferences = GetIt.instance();
  GlobalKey _showCaseKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    var screenHasOpen = preferences.getBool(quesSignMotionOpened) ?? false;
    if(!screenHasOpen){
      // Timer(const Duration(milliseconds: 500), () {
      //   WidgetsBinding.instance.addPostFrameCallback((_) => ShowCaseWidget.of(context).startShowCase([_showCaseKey]));
      //   setState(() {});
      // });
    }
  }

  final _formKey = GlobalKey<FormState>();

  var signValueTextCtrl = TextEditingController();



  @override
  Widget build(BuildContext context) {
    return Container(
          padding: const EdgeInsets.all(10),
          child:
          SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
            
                Container(
                  padding: const EdgeInsets.all(10),
                  width: AppDimensions.getWidth(context, 80),
                  height: AppDimensions.getWidth(context, 80),
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), color:  Colors.white),
                  child:
                  Center(child: Image.asset(widget.questionEntity.questionImg!)),
                ),
            
                SizedBox(height: AppDimensions.getHeight(context, 5),),
            
                Form(
                  key: _formKey,
                  child: SizedBox(
                    width: AppDimensions.getWidth(context, 80),
                    child:
                    CustomInputWidget(
                      kController: signValueTextCtrl,
                      hintText: Strings.enter.tr(),
                      onChanged: (value) {
                        Timer(const Duration(milliseconds: 400), () {
                          FocusManager.instance.primaryFocus?.unfocus();

                        });

                        Timer(const Duration(milliseconds: 600), () {
                          if(_formKey.currentState!.validate()){
                          }
                        });

                        },
                      validator: (value) {
                        // FocusManager.instance.primaryFocus?.unfocus();
                        //
                        //

                        if(value==null || value.isEmpty)
                          return Strings.enter.tr();

                        if(!_checkCorrectValue(value)){
                          _checkWrongAnswerCount();
                          return Strings.wrong.tr();
                        }
                        return null;
                        },
                    ),
                  ),
                ),
            
            
                SizedBox(height: AppDimensions.getHeight(context, 2),),
            
                Padding(
                    padding: const EdgeInsets.all(10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SizedBox(width: 86 , height: 156 , child: Image.asset(ProjectAssets.img.kidHi.path)),
                        const SizedBox(width: 10,),
                        Flexible(child: AppText(text: Strings.lblWhatSign.tr(), size: 18, fontType: 2, color: Colors.black,))
                      ])
                ),
                SizedBox(height: AppDimensions.getHeight(context, 3),),
              ],
            ),
          )
    );
  }




  bool _checkCorrectValue(String value){
    if(value==widget.questionEntity.correctValue){
      widget.questionEntity.starsGrade = 1;
      BlocProvider.of<GamingBloc>(context).add(UpdateDoneQuestionEvent(entity: widget.questionEntity));
      return true;
    }

    else return false;
  }


  int wrongCount = 0;
  _checkWrongAnswerCount(){
    wrongCount++;
    if(wrongCount==3){
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (BuildContext context) {
          return WrongAnswerDialog(
              onRetryClick: () {
                Navigator.pop(context);
                signValueTextCtrl.clear();
                setState(() {});
              }
          );
        },
      );
      wrongCount = 0;
    }
  }

}
