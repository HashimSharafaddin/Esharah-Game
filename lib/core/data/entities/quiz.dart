import 'package:drift/drift.dart';
import 'package:sign_lang_game/core/data/db/database.dart';
import 'package:sign_lang_game/core/data/entities/questions.dart';
import 'package:sign_lang_game/core/data/entities/stage.dart';

class QuizEntity {


  int? id;
  int? quizNo;
  int? questionsCount;
  String? quizImg;
  String? quizName;
  double? starsGrade;
  int? stageNo;
  List<QuestionEntity>? questionsOfQuizList;

  // String? stageDesc;


  QuizEntity({
    this.id,
    this.quizNo,
    this.questionsCount,
    this.quizName,
    this.quizImg,
    this.starsGrade,
    this.stageNo,
    this.questionsOfQuizList,
  });



  QuizCompanion toCompanion() {
    return QuizCompanion(
      quizNo: Value(quizNo ?? 0),
      questionsCount: Value(questionsCount ?? 0),
      quizName: Value(quizName ?? ''),
      quizImg: Value(quizImg ?? ''),
      starsGrade: Value(starsGrade ?? 0),
      stageNo: Value(stageNo ?? 0),
    );
  }




  static Future<void> saveListOfQuizes(AppDatabase db, List<QuizEntity> quizList) async {
    await Future.forEach(quizList, (qEntity) async {
      await saveSingleQuizEntity(db, qEntity);

      if(qEntity.questionsOfQuizList!=null && qEntity.questionsOfQuizList!.isNotEmpty){
        await QuestionEntity.saveListOfQuestions(db, qEntity.questionsOfQuizList!);
      }
    });
  }

  static Future<void> saveSingleQuizEntity(AppDatabase db, QuizEntity qEntity) async {
    await db.into(db.quiz).insertOnConflictUpdate(qEntity.toCompanion());
  }





  static Future<QuizEntity?> getQuizWithQuestions(AppDatabase db,  int stageNo) async {
    var quiz = await StageEntity.getRelatedQuiz(db, stageNo);
    List<QuestionEntity> questions = await (db.select(db.question)
      ..where((tbl) => tbl.quizNo.equals(quiz!.quizNo!))
      ..orderBy([(t) => OrderingTerm(expression: t.questionNo)])).get();
    quiz!.questionsOfQuizList = questions;


    for(QuestionEntity entity in questions){
      entity.optionsList =  await (db.select(db.questionOptions)..where((tbl) => tbl.questionNo.equals(entity.questionNo!))).get();
    }
    return quiz;
  }


}



