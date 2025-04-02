import 'package:bloc/bloc.dart';
import 'package:drift/drift.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';
import 'package:sign_lang_game/core/data/db/tables.dart';
import 'package:sign_lang_game/core/data/entities/questions.dart';
import 'package:sign_lang_game/core/data/entities/quiz.dart';

import '../../../core/data/db/database.dart';
import '../../../core/data/entities/level.dart';
import '../../../core/data/entities/stage.dart';
import '../../levels/bloc/levels_bloc.dart';

part 'gaming_event.dart';
part 'gaming_state.dart';

class GamingBloc extends Bloc<GamingEvent, GamingState> {


  final AppDatabase database;


  GamingBloc({required this.database}):super(GamingInitial()) {on<GamingEvent>(_mapGamingEventToState);}

  GamingState get initialState => GamingInitial();



  _mapGamingEventToState(GamingEvent event, Emitter<GamingState> state) async {

    if (event is GetStagesByNumberEvent) {
      StageEntity? stage = await StageEntity.getStagesByNumber(database, event.stageNo!);
      if(stage!=null){
        debugPrint("gamingBloc GetStagesByNumberEvent stage != null");
        emit(StageDetailsLoadedFromDb(stageEntity: stage));
      }
    }

    if (event is UpdateDoneStageEvent) {
      await updateDoneStageEntity(database, event.entity);
    }

    if (event is GetQuizQuestionsEvent) {
      StageEntity? stage = await StageEntity.getStagesByNumber(database, event.stageNo!);
      QuizEntity? quiz = await QuizEntity.getQuizWithQuestions(database, event.stageNo!);

      if(quiz!=null && stage!=null){
        debugPrint("gamingBloc GetQuizQuestionsEvent quiz!=null && stage!=null");
        emit(QuizDetailsLoadedFromDb(quizEntity: quiz, stageEntity: stage));
      }
    }

    if (event is UpdateDoneQuestionEvent) {
      bool shouldUpdateQuiz = event.entity.isDoneFlag == 0;

      await updateDoneQuestion(database, event.entity);
      QuizEntity? quizEntity = await (database.select(database.quiz)..where((tbl) => tbl.quizNo.equals(event.entity.quizNo!))).getSingleOrNull();

      if(shouldUpdateQuiz){
        double stars = 3 / quizEntity!.questionsCount! ;
        quizEntity.starsGrade = quizEntity.starsGrade! + stars;

        if(quizEntity.starsGrade! > 3) quizEntity.starsGrade = 3;
        updateQuizStarts(database, quizEntity);
      }
      add(GetQuizQuestionsEvent(stageNo: quizEntity!.stageNo!));
    }

    if (event is UpdateDoneQuizEvent) {
      await updateDoneQuiz(database, event.entity);
    }

    if (event is UpdateNextLevelEvent) {
      await updateNextLevelEntity(database, event.currentLevelId);
      emit(NextLevelIsOpened(isOpened: true));
      // add(LevelsScreenStarted());
    }

    if (event is SignMotionSuccessEvent) {
      emit(SignMotionSuccessState(questionEntity: event.entity));
    }

  }



////////////////////////////////////////////////////////////////////////////////////////////////////////////


  static Future<void> updateDoneQuestion(AppDatabase db, QuestionEntity entity) async {
    db.update(db.question)
      ..where((tbl) => tbl.questionNo.equals(entity.questionNo!))
      ..write(QuestionCompanion(isDoneFlag: const Value(1), starsGrade: Value(entity.starsGrade!)));

    await updateNExtQuestion(db, entity.questionNo! );
  }

  static Future<void> updateNExtQuestion(AppDatabase db, int currentId) async {
    final nextId = currentId + 1;
    QuestionEntity? question = await (db.select(db.question)..where((tbl) => tbl.questionNo.equals(nextId))).getSingleOrNull();
    if(question!=null){
      db.update(db.question)
        ..where((tbl) => tbl.questionNo.equals(question.questionNo!))
        ..write(const QuestionCompanion(isOpenFlag: Value(1)));
    }
  }


  static Future<void> updateQuizStarts(AppDatabase db, QuizEntity entity) async {
    db.update(db.quiz)
      ..where((tbl) => tbl.quizNo.equals(entity.quizNo!))
      ..write(QuizCompanion(starsGrade: Value(entity.starsGrade!)));
  }

  static Future<void> updateDoneQuiz(AppDatabase db, QuizEntity entity) async {
    db.update(db.quiz)
      ..where((tbl) => tbl.quizNo.equals(entity.quizNo!))
      ..write(QuizCompanion(starsGrade: Value(entity.starsGrade!)));

    StageEntity? stage = await StageEntity.getStagesByNumber(db, entity.stageNo!);
    stage!.starsGrade = entity.starsGrade;
    await updateDoneStageEntity(db, stage);
  }


///////////////////////////////

  static Future<void> updateDoneStageEntity(AppDatabase db, StageEntity entity) async {
    db.update(db.stage)
      ..where((tbl) => tbl.stageNo.equals(entity.stageNo!))
      ..write(StageCompanion(isDoneFlag: const Value(1), starsGrade: Value(entity.starsGrade!)));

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
