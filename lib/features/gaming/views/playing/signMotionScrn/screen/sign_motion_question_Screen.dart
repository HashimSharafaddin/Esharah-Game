
import 'dart:async';
import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:showcaseview/showcaseview.dart';
import 'package:sign_lang_game/config/constants.dart';
import 'package:sign_lang_game/config/strings.dart';
import 'package:sign_lang_game/core/presentation/main_button.dart';
import 'package:sign_lang_game/features/routes/app_router.dart';
import '../../../../../../config/app_dimensions.dart';
import '../../../../../../config/theme/gen/assets.gen.dart';
import '../../../../../../core/data/entities/questions.dart';
import '../../../../../../core/presentation/app_texts.dart';
import 'package:shared_preferences/shared_preferences.dart';


class SignMotionQuestionScreen extends StatefulWidget {

  final QuestionEntity questionEntity;

  const SignMotionQuestionScreen({required this.questionEntity});

  @override
  State<SignMotionQuestionScreen> createState() => _SignMotionQuestionScreenState();
}

class _SignMotionQuestionScreenState extends State<SignMotionQuestionScreen> {


  SharedPreferences preferences = GetIt.instance();
  GlobalKey _showCaseKey = GlobalKey();


  @override
  void initState() {
    super.initState();



    var screenHasOpen = preferences.getBool(quesSignMotionOpened) ?? false;
    if(!screenHasOpen){
      Timer(const Duration(seconds: 1), () {
        WidgetsBinding.instance.addPostFrameCallback((_) => ShowCaseWidget.of(context).startShowCase([_showCaseKey]));
        setState(() {});
      });
  }
  }




  @override
  Widget build(BuildContext context) {
    return Container(
          padding: const EdgeInsets.all(10),
          child:
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [

              Container(
                margin: const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
                padding: const EdgeInsets.all(10),
                width: AppDimensions.getWidth(context, 80),
                height: AppDimensions.getWidth(context, 80),
                decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), color:  Colors.white),
                child:

                  Center(
                      child:
                      widget.questionEntity.questionType! == signMotionQuestionType2 ?
                      AppText(text: widget.questionEntity.questionDesc, size: 50, fontType: 2, color: Colors.black,) :
                      Image.asset(widget.questionEntity.questionImg!)
                  ),
                ),

                SizedBox(height: AppDimensions.getHeight(context, 20),),


              Showcase.withWidget(
                key: _showCaseKey,
                height: AppDimensions.getHeight(context, 30),
                width: AppDimensions.getWidth(context, 100),
                tooltipPosition: TooltipPosition.top ,
                targetShapeBorder: CircleBorder(),
                onTargetClick: () {
                  preferences.setBool(quesSignMotionOpened, true);
                },
                disposeOnTap: true,
                blurValue: 4,
                container: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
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
                child:

                MainButton(
                    text: Strings.openCam.tr(),
                    suffixWidget: Icon(Icons.camera_alt, color: Colors.white,),
                    onTap: () {
                      preferences.setBool(quesSignMotionOpened, true);
                      context.pushRoute(VideoCameraRoute(questionEntity: widget.questionEntity));
                    }
                ),
              )



              ],
            )
        );
  }

}
