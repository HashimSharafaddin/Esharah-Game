import 'package:drift/drift.dart';
import 'package:sign_lang_game/core/data/db/database.dart';
import 'package:sign_lang_game/core/data/entities/learning.dart';
import 'package:sign_lang_game/core/data/entities/quiz.dart';


const int learningStageType  = 1;
const int quizStageType  = 2;

class StageEntity {

  int? id;
  int? stageNo;
  int? stageType;
  String? stageName;
  String? stageImg;
  String? stageDesc;
  double? starsGrade;
  int? isDoneFlag;
  int? isOpenFlag;
  bool? isLastStage;
  int? levelId;
  LearningEntity? learningStage;
  QuizEntity? quizStage;



  StageEntity({
    this.id,
    this.stageNo,
    this.stageType,
    this.stageName,
    this.stageDesc,
    this.stageImg,
    this.starsGrade,
    this.isOpenFlag,
    this.isDoneFlag,
    this.levelId,
    this.isLastStage,
    this.learningStage,
    this.quizStage,
  });


  StageCompanion toCompanion() {
    return StageCompanion(
      stageName: Value(stageName ?? ''),
      stageDesc: Value(stageDesc ?? ''),
      stageImg: Value(stageImg ?? ''),
      stageNo: Value(stageNo ?? 0),
      stageType: Value(stageType ?? 0),
      starsGrade: Value(starsGrade ?? 0),
      isOpenFlag: Value(isOpenFlag ?? 0),
      isDoneFlag: Value(isDoneFlag ?? 0),
      levelId: Value(levelId ?? 0),
      isLastStage: Value(isLastStage ?? false),
    );
  }








  static Future<void> saveListOfStages(AppDatabase db, List<StageEntity> levelEntityList) async {
    await Future.forEach(levelEntityList, (sEntity) async {
      await saveSingleStageEntity(db, sEntity);
    });
  }
  static Future<void> saveSingleStageEntity(AppDatabase db, StageEntity sEntity) async {
    await db.into(db.stage).insertOnConflictUpdate(sEntity.toCompanion());
  }





  static Future<StageEntity?> getStagesByNumber(AppDatabase db,  int stageNo) async {
    StageEntity? stage = await (db.select(db.stage)..where((tbl) => tbl.stageNo.equals(stageNo))).getSingleOrNull();
    stage!.learningStage = await getRelatedLearning(db, stage.stageNo!);
    stage.quizStage = await getRelatedQuiz(db, stage.stageNo!);
    return stage;
  }




  static Future<QuizEntity?> getRelatedQuiz(AppDatabase db,  int sNo) async {
    QuizEntity? quiz = await (db.select(db.quiz)..where((tbl) => tbl.stageNo.equals(sNo))).getSingleOrNull();
    return quiz;
  }

  static Future<LearningEntity?> getRelatedLearning(AppDatabase db,  int sNo) async {
    LearningEntity? quiz = await (db.select(db.learning)..where((tbl) => tbl.stageNo.equals(sNo))).getSingleOrNull();
    return quiz;
  }



}




