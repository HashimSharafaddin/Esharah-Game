import 'package:drift/drift.dart';
import 'package:sign_lang_game/core/data/db/database.dart';

class SignMotionEntity {


  int? id;
  int? motionNo;
  String? motionName;
  String? motionDesc;
  String? motionImg;
  int? starsGrade;
  int? isDoneFlag;
  int? isOpenFlag;
  int? isCurrentFlag;
  int? quizId;


  SignMotionEntity({
    this.id,
    this.motionNo,
    this.motionName,
    this.motionDesc,
    this.motionImg,
    this.starsGrade,
    this.isOpenFlag,
    this.isDoneFlag,
    this.isCurrentFlag,
    this.quizId,
  });


}



