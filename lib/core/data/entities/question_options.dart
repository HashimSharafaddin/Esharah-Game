import 'package:drift/drift.dart';
import 'package:sign_lang_game/core/data/db/database.dart';


const int labelOption  = 1;
const int imageOption  = 2;



class QuestionOptionsEntity {

  int? id;
  int? optionNo;
  int? optionType;
  String? optionValue;
  String? optionImg;
  String? optionDesc;
  int? questionNo;



  QuestionOptionsEntity({
    this.id,
    this.optionNo,
    this.optionType,
    this.optionValue,
    this.optionImg,
    this.optionDesc,
    this.questionNo,
  });


  QuestionOptionsCompanion toCompanion() {
    return QuestionOptionsCompanion(
      optionNo: Value(optionNo ?? 0),
      optionType: Value(optionType ?? 0),
      optionValue: Value(optionValue ?? ''),
      optionDesc: Value(optionDesc ?? ''),
      optionImg: Value(optionImg ?? ''),
      questionNo: Value(questionNo ?? 0),
    );
  }


  static Future<void> saveListOfOptions(AppDatabase db, List<QuestionOptionsEntity> optionsList) async {
    await Future.forEach(optionsList, (optionEntity) async {
      var optionNo = optionsList.indexOf(optionEntity);
      optionEntity.optionNo = optionNo +1;
      await saveSingleOptionEntity(db, optionEntity);
    });
  }

  static Future<void> saveSingleOptionEntity(AppDatabase db, QuestionOptionsEntity qEntity) async {
    await db.into(db.questionOptions).insertOnConflictUpdate(qEntity.toCompanion());
  }


}



