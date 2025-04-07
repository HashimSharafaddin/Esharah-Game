import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:drift/drift.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:sign_lang_game/core/data/db/database.dart';
import 'package:sign_lang_game/core/data/entities/question_options.dart';
import 'package:sign_lang_game/core/data/entities/questions.dart';
import 'package:sign_lang_game/core/data/entities/stage.dart';

import '../../../config/data_list.dart';
import '../../../core/data/entities/learning.dart';
import '../../../core/data/entities/level.dart';
import '../../../core/data/entities/playlist.dart';
import '../../../core/data/entities/quiz.dart';

part 'levels_event.dart';
part 'levels_state.dart';

class LevelsBloc extends Bloc<LevelsEvent, LevelsState> {
  final AppDatabase database;
  LevelsBloc({required this.database}):super(LevelsInitial()) {on<LevelsEvent>(_mapLevelEventToState);}

  LevelsState get initialState => LevelsInitial();


  _mapLevelEventToState(LevelsEvent event, Emitter<LevelsState> state) async {

    if (event is FirstAppOpenEvent) {


    }
    if (event is StartPlayingEvent) {
      List<LevelEntity> levelEntityList = await database.select(database.level).get();

      if(levelEntityList.isEmpty){
        LevelEntity.saveListOfLevel(database, generateLevelsList());
        StageEntity.saveListOfStages(database, generateStagesList());
        QuizEntity.saveListOfQuizes(database, generateQuizList());
        LearningEntity.saveListOfLearnings(database, generateLearningList());
      }
    }


/////////////////////////////////////////////////////

    if (event is LevelsScreenStarted || event is GetLevelsFromDb) {
      List<LevelEntity> leveList = await database.select(database.level).get();

      for(LevelEntity entity in leveList){
        entity.stagesEntityList = await getStagesByLevel(database, entity.id!);
      }
      if( leveList.isNotEmpty){
        emit(LevelsLoadedFromDb(lvlList: leveList));
      }

    }

    if (event is GetStagesByLevelEvent) {
      LevelEntity? levelEntity = await (database.select(database.level)..where((tbl) => tbl.id.equals(event.level_id!))).getSingleOrNull();
      levelEntity!.stagesEntityList = await getStagesByLevel(database, levelEntity.id!);
      if( levelEntity.stagesEntityList!.isNotEmpty){
        emit(LevelAndStagesLoadedFromDb(levelEntity: levelEntity));
      }
    }

/////////////////////////////////////////////////////////

    if (event is UpdateStageEvent) {
      await updateDoneStageEntity(database, event.entity);

      if(event.entity.isLastStage!){
        updateNextLevelEntity(database, event.entity.levelId!);
      }

      LevelEntity? levelEntity = await (database.select(database.level)..where((tbl) => tbl.id.equals(event.entity.levelId!))).getSingleOrNull();
      levelEntity!.stagesEntityList = await getStagesByLevel(database, levelEntity.id!);
      if( levelEntity.stagesEntityList!.isNotEmpty){
        emit(LevelAndStagesLoadedFromDb(levelEntity: levelEntity));
      }
      add(LevelsScreenStarted());
    }

  }



  static Future<List<StageEntity>?> getStagesByLevel(AppDatabase db,  int entityId) async {
    List<StageEntity>? stages = await (db.select(db.stage)..where((tbl) => tbl.levelId.equals(entityId))).get();
    for(StageEntity entity in stages){
      entity.learningStage = await StageEntity.getRelatedLearning(db, entity.stageNo!);
      entity.quizStage = await StageEntity.getRelatedQuiz(db, entity.stageNo!);
    }
    return stages;
  }



///////////////////////////////

  static Future<void> updateDoneStageEntity(AppDatabase db, StageEntity entity) async {
    db.update(db.stage)
      ..where((tbl) => tbl.stageNo.equals(entity.stageNo!))
      ..write(StageCompanion(isDoneFlag: Value(1), starsGrade: Value(entity.starsGrade!)));

    await updateNExtStageEntity(db, entity.stageNo! );
  }
  static Future<void> updateNExtStageEntity(AppDatabase db, int currentId) async {
    final nextId = currentId + 1;
    StageEntity? stages = await (db.select(db.stage)..where((tbl) => tbl.stageNo.equals(nextId))).getSingleOrNull();
    if(stages!=null){
       db.update(db.stage)
        ..where((tbl) => tbl.stageNo.equals(stages.stageNo!))
        ..write(const StageCompanion(isOpenFlag: Value(1)));
    }
  }


//////////////////////////////////////////////////

  static Future<void> updateNextLevelEntity(AppDatabase db, int currentId) async {
    final nextId = currentId + 1;
    LevelEntity? level = await (db.select(db.level)..where((tbl) => tbl.id.equals(nextId))).getSingleOrNull();
    if(level!=null){
      db.update(db.level)..where((tbl) => tbl.levelNo.equals(level.levelNo!))
        ..write(const LevelCompanion(isOpenFlag: Value(1), isCurrentFlag: Value(1)));
    }
  }



}
