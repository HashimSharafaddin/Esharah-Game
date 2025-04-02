import 'package:drift/drift.dart';
import 'package:sign_lang_game/core/data/db/database.dart';

class LearningEntity {

  int? id;
  int? learningNo;
  String? learningName;
  String? learningDesc;
  String? learningValue;
  String? learningImg;
  String? signLangImg;
  double? starsGrade;
  int? stageNo;

  LearningEntity({
    this.id,
    this.learningNo,
    this.learningName,
    this.learningDesc,
    this.learningImg,
    this.starsGrade,
    this.learningValue,
    this.signLangImg,
    this.stageNo,
  });



  LearningCompanion toCompanion() {
    return LearningCompanion(
      learningNo: Value(learningNo ?? 0),
      learningName: Value(learningName ?? ''),
      learningDesc: Value(learningDesc ?? ''),
      learningValue: Value(learningValue ?? ''),
      signLangImg: Value(signLangImg ?? ''),
      learningImg: Value(learningImg ?? ''),
      starsGrade: Value(starsGrade ?? 0),
      stageNo: Value(stageNo ?? 0),

    );
  }



  static Future<void> saveListOfLearnings(AppDatabase db, List<LearningEntity> levelEntityList) async {
    await Future.forEach(levelEntityList, (sEntity) async {
      await saveSingleLearningEntity(db, sEntity);
    });
  }

  static Future<void> saveSingleLearningEntity(AppDatabase db, LearningEntity sEntity) async {
    await db.into(db.learning).insertOnConflictUpdate(sEntity.toCompanion());
  }




}



