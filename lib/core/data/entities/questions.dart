import 'package:drift/drift.dart';
import 'package:sign_lang_game/core/data/db/database.dart';
import 'package:sign_lang_game/core/data/entities/question_options.dart';

const int optionsQuestionTypeOne  = 1;
const int optionsQuestionTypeTwo  = 2;
const int signMotionQuestionType1  = 10;
const int signMotionQuestionType2  = 20;
const int inputQuestionType  = 100;



class QuestionEntity {


  int? id;
  int? questionNo;
  int? questionType;
  String? questionName;
  String? questionDesc;
  String? questionImg;
  String? correctValue;
  double? starsGrade;
  int? isDoneFlag;
  int? isOpenFlag;
  int? quizNo;
  List<QuestionOptionsEntity>? optionsList;


  QuestionEntity({
    this.id,
    this.questionNo,
    this.questionType,
    this.questionName,
    this.questionDesc,
    this.questionImg,
    this.correctValue,
    this.starsGrade,
    this.isOpenFlag,
    this.isDoneFlag,
    this.quizNo,
    this.optionsList,
  });




  QuestionCompanion toCompanion() {
    return QuestionCompanion(
      questionNo: Value(questionNo ?? 0),
      questionType: Value(questionType ?? 0),
      questionName: Value(questionName ?? ''),
      questionDesc: Value(questionDesc ?? ''),
      correctValue: Value(correctValue ?? ''),
      questionImg: Value(questionImg ?? ''),
      isDoneFlag: Value(isDoneFlag ?? 0),
      isOpenFlag: Value(isOpenFlag ?? 0),
      starsGrade: Value(starsGrade ?? 0),
      quizNo: Value(quizNo ?? 0),
    );
  }



  static Future<void> saveListOfQuestions(AppDatabase db, List<QuestionEntity> quizList) async {
    await Future.forEach(quizList, (qEntity) async {
      await saveSingleQuestionEntity(db, qEntity);
      if(qEntity.optionsList!=null && qEntity.optionsList!.isNotEmpty){
        await QuestionOptionsEntity.saveListOfOptions(db, qEntity.optionsList!);
      }
    });
  }

  static Future<void> saveSingleQuestionEntity(AppDatabase db, QuestionEntity qEntity) async {
    await db.into(db.question).insertOnConflictUpdate(qEntity.toCompanion());
  }

}



