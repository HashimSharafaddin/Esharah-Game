import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'package:sign_lang_game/core/data/db/tables.dart';

import '../entities/learning.dart';
import '../entities/level.dart';
import '../entities/playlist.dart';
import '../entities/question_options.dart';
import '../entities/questions.dart';
import '../entities/quiz.dart';
import '../entities/stage.dart';

part 'database.g.dart';

@DriftDatabase(tables: [TodoEntries, Categories, Playlist, Level, Stage, Learning, Quiz, Question, QuestionOptions])
class AppDatabase extends _$AppDatabase {

  static AppDatabase instance() => AppDatabase();

  AppDatabase() : super(_openConnection());


  // AppDb([QueryExecutor? e])
  //     : super(
  //   e ??
  //       driftDatabase(
  //         name: 'todo-app',
  //         native: const DriftNativeOptions(
  //           databaseDirectory: getApplicationSupportDirectory,
  //         ),
  //         web: DriftWebOptions(
  //           sqlite3Wasm: Uri.parse('sqlite3.wasm'),
  //           driftWorker: Uri.parse('drift_worker.js'),
  //           onResult: (result) {
  //             if (result.missingFeatures.isNotEmpty) {
  //               debugPrint(
  //                 'Using ${result.chosenImplementation} due to unsupported '
  //                     'browser features: ${result.missingFeatures}',
  //               );
  //             }
  //           },
  //         ),
  //       ),
  // );
  //
  // AppDb.forTesting(DatabaseConnection super.connection);

  @override
  int get schemaVersion => 1;
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'db.sqlite'));

    return NativeDatabase.createInBackground(file);
  });
}





