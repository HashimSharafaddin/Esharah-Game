import 'package:drift/drift.dart';
import 'package:sign_lang_game/core/data/db/database.dart';

class PlaylistEntity {

  int? id;
  String? name;
  int? numberOfSongs;
  int? userId;

  PlaylistEntity({this.id, this.name, this.numberOfSongs, this.userId});


  PlaylistCompanion toCompanion() {
    return PlaylistCompanion(
      id: Value(id ?? -1),
      name: Value(name ?? ''),
      numberOfSongs: Value(numberOfSongs ?? 0),
      userId: Value(userId ?? -1),
    );
  }

  static Future<void> saveSinglePlaylistEntity(PlaylistEntity playlistEntity) async {
    AppDatabase db = AppDatabase.instance();
    await db.into(db.playlist).insertOnConflictUpdate(playlistEntity.toCompanion());
  }

  static Future<void> saveListOfPlaylist(
      List<PlaylistEntity> playlistEntityList) async {
    await Future.forEach(playlistEntityList, (playlistEntity) async {
      await saveSinglePlaylistEntity(playlistEntity);
    });
  }


  static Future<List<PlaylistEntity>> queryAllPlaylists() async {
    AppDatabase db = AppDatabase.instance();
    List<PlaylistEntity> playlistEntityList = await db.select(db.playlist).get();
    return playlistEntityList;
  }

  static Future<PlaylistEntity?> queryPlaylistById(int playlistId) async {
    AppDatabase db = AppDatabase.instance();
    PlaylistEntity? playlistEntity = await (db.select(db.playlist)
      ..where((tbl) => tbl.id.equals(playlistId))).getSingleOrNull();
    return playlistEntity;
  }

  static Future<PlaylistEntity?> queryPlaylistByUserId(int userId) async {
    AppDatabase db = AppDatabase.instance();
    PlaylistEntity? playlistEntity = await (db.select(db.playlist)..where((tbl) => tbl.userId.equals(userId)))
        .getSingleOrNull();
    return playlistEntity;
  }


}



