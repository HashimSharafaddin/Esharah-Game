import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating/flutter_rating.dart';
import 'package:sign_lang_game/core/data/entities/stage.dart';
import '../../../../../config/app_dimensions.dart';
import '../../../../../config/colors.dart';
import '../../../../../config/strings.dart';
import '../../../../../config/theme/gen/assets.gen.dart';
import '../../../../../core/presentation/main_button.dart';


class SuccessQuizDialog extends StatefulWidget {


  final StageEntity entity;
  final VoidCallback onNextClick;


  const SuccessQuizDialog({required this.entity, required this.onNextClick, super.key});

  @override
  SuccessQuizDialogState createState() => SuccessQuizDialogState();
}

class SuccessQuizDialogState extends State<SuccessQuizDialog> {

  @override
  Widget build(BuildContext context) {
    return
      Dialog(
          insetPadding:  EdgeInsets.symmetric(horizontal: 25.0, vertical: AppDimensions.getHeight(context, 5)),
          backgroundColor: colorPrimary,

          child:
          Padding(padding: const EdgeInsets.all(15),
            child:
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [

                  Container(
                      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
                      width: AppDimensions.getWidth(context, 70),
                      height: AppDimensions.getWidth(context, 80),
                      child: Image.asset(ProjectAssets.img.imgRight.path,height: 25, width: 25,)
              ),




                  // Expanded(
                  //   child:
                    StarRating(
                      size: 50,
                      allowHalfRating: true,
                      rating: widget.entity.starsGrade!,
                      starCount: 3,
                    ),
                  // ),


                  SizedBox(height: 30),

                  Container(
                      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 25),
                      child:
                      MainButton(
                        text: Strings.next.tr(),
                        color: colorButton,
                        suffixWidget: Icon(Icons.navigate_next,  size: 30, color: Colors.white,),
                        onTap: widget.onNextClick,
                      )

                   ),


                ],
              )
          )
      );
  }




}

