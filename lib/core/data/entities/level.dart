import 'package:drift/drift.dart';
import 'package:flutter/cupertino.dart';
import 'package:sign_lang_game/core/data/db/database.dart';
import 'package:sign_lang_game/core/data/entities/stage.dart';

class LevelEntity {


  int? id;
  String? levelName;
  String? levelImg;
  int? levelNo;
  int? isCurrentFlag;
  int? isOpenFlag;
  List<StageEntity>? stagesEntityList;


  LevelEntity({this.id, this.levelName, this.levelNo,  this.levelImg, this.isOpenFlag, this.isCurrentFlag, this.stagesEntityList});


  LevelCompanion toCompanion() {
    return LevelCompanion(
      levelName: Value(levelName ?? ''),
      levelImg: Value(levelImg ?? ''),
      levelNo: Value(levelNo ?? 0),
      isOpenFlag: Value(isOpenFlag ?? 0),
      isCurrentFlag: Value(isCurrentFlag ?? 0),
    );
  }


  int getDoneStagesCount(){
    int doneStages = 0;
    for(StageEntity stage in stagesEntityList!){
      if(stage.isDoneFlag==1){
        doneStages++;
      }
    }
    return doneStages;
  }

  //



  static Future<void> saveListOfLevel(AppDatabase db, List<LevelEntity> levelEntityList) async {
    debugPrint("saveListOfLevel len : ${levelEntityList.length}");
    await Future.forEach(levelEntityList, (entity) async {
      await saveSingleLevelEntity(db, entity);
    });
  }
  static Future<void> saveSingleLevelEntity(AppDatabase db, LevelEntity entity) async {
    await db.into(db.level).insert(entity.toCompanion());
  }


  //
  //
  // //
  // //
  // static Future<List<LevelEntity>> queryAllLevels() async {
  //   AppDatabase db = AppDatabase.instance();
  //   List<LevelEntity> LevelEntityList = await db.select(db.level).get();
  //   return LevelEntityList;
  // }
  //
  // static Future<LevelEntity?> queryPlaylistById(int playlistId) async {
  //   AppDatabase db = AppDatabase.instance();
  //   LevelEntity? LevelEntity = await (db.select(db.playlist)
  //     ..where((tbl) => tbl.id.equals(playlistId))).getSingleOrNull();
  //   return LevelEntity;
  // }
  //
  // static Future<LevelEntity?> queryPlaylistByUserId(int userId) async {
  //   AppDatabase db = AppDatabase.instance();
  //   LevelEntity? LevelEntity = await (db.select(db.playlist)..where((tbl) => tbl.userId.equals(userId)))
  //       .getSingleOrNull();
  //   return LevelEntity;
  // }


}



