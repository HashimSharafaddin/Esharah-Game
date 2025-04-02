import 'dart:ui';

export 'dart:ui' show Color;

import 'package:drift/drift.dart';
import 'package:sign_lang_game/core/data/entities/level.dart';
import 'package:sign_lang_game/core/data/entities/questions.dart';
import 'package:sign_lang_game/core/data/entities/quiz.dart';
import 'package:sign_lang_game/core/data/entities/stage.dart';

import '../entities/learning.dart';
import '../entities/playlist.dart';
import '../entities/question_options.dart';

@DataClassName('TodoEntry')
class TodoEntries extends Table with AutoIncrementingPrimaryKey {
  TextColumn get description => text()();

  // Todo entries can optionally be in a category.
  IntColumn get category => integer().nullable().references(Categories, #id)();

  // Assume that this column didn't exist in the first version of the app, it
  // was added later.
  // After adding it, the `schemaVersion` in the database class was incremented
  // to 2 and a migration was written.
  //
  // With drift, database migrations can be unit-tested. See the readme of this
  // example for details.
  DateTimeColumn get dueDate => dateTime().nullable()();
}

@DataClassName('Category')
class Categories extends Table with AutoIncrementingPrimaryKey {
  TextColumn get name => text()();

  // We can use type converters to store custom classes in tables.
  // Here, we're storing colors as integers.
  IntColumn get color => integer().map(const ColorConverter())();
}

// Tables can mix-in common definitions if needed
mixin AutoIncrementingPrimaryKey on Table {
  IntColumn get id => integer().autoIncrement()();
}

class ColorConverter extends TypeConverter<Color, int> {
  const ColorConverter();

  @override
  Color fromSql(int fromDb) => Color(fromDb);

  @override
  // ignore: deprecated_member_use
  int toSql(Color value) => value.value;
}


@UseRowClass(PlaylistEntity)
class Playlist extends Table {
  IntColumn get id => integer()();
  TextColumn get name => text()();
  IntColumn get numberOfSongs => integer()();
  IntColumn get userId => integer()();

  ///Specifying which from the field above is the primary key
  @override
  Set<Column> get primaryKey => {id};
}

@UseRowClass(LevelEntity)
class Level extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get levelName => text()();
  TextColumn get levelImg => text()();
  IntColumn get levelNo => integer()();
  IntColumn get isCurrentFlag => integer()();
  IntColumn get isOpenFlag => integer()();

  ///Specifying which from the field above is the primary key
  // @override
  // Set<Column> get primaryKey => {id};
}


@UseRowClass(StageEntity)
class Stage extends Table {

  IntColumn get id => integer().autoIncrement()();
  TextColumn get stageName => text()();
  TextColumn get stageDesc => text()();
  TextColumn get stageImg => text()();
  IntColumn get stageNo => integer()();
  IntColumn get stageType => integer()();
  RealColumn get starsGrade => real()();
  IntColumn get isDoneFlag => integer()();
  IntColumn get isOpenFlag => integer()();
  IntColumn get levelId => integer()();
  BoolColumn get isLastStage => boolean()();

}

@UseRowClass(LearningEntity)
class Learning extends Table {

  IntColumn get id => integer().autoIncrement()();
  IntColumn get learningNo => integer()();
  TextColumn get learningName => text()();
  TextColumn get learningDesc => text()();
  TextColumn get learningValue => text()();
  TextColumn get signLangImg => text()();
  TextColumn get learningImg => text()();
  RealColumn get starsGrade => real()();
  IntColumn get stageNo => integer()();
}


@UseRowClass(QuizEntity)
class Quiz extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get quizNo => integer()();
  IntColumn get questionsCount => integer()();
  TextColumn get quizName => text()();
  TextColumn get quizImg => text()();
  RealColumn get starsGrade => real()();
  IntColumn get stageNo => integer()();
}


@UseRowClass(QuestionEntity)
class Question extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get questionNo => integer()();
  IntColumn get questionType => integer()();
  TextColumn get questionName => text()();
  TextColumn get questionDesc => text()();
  TextColumn get questionImg => text()();
  TextColumn get correctValue => text()();
  RealColumn get starsGrade => real()();
  IntColumn get isDoneFlag => integer()();
  IntColumn get isOpenFlag => integer()();
  IntColumn get quizNo => integer()();
}

@UseRowClass(QuestionOptionsEntity)
class QuestionOptions extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get optionNo => integer()();
  IntColumn get optionType => integer()();
  TextColumn get optionDesc => text()();
  TextColumn get optionImg => text()();
  TextColumn get optionValue => text()();
  IntColumn get questionNo => integer()();

}

