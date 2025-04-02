// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $CategoriesTable extends Categories
    with TableInfo<$CategoriesTable, Category> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CategoriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _colorMeta = const VerificationMeta('color');
  @override
  late final GeneratedColumnWithTypeConverter<Color, int> color =
      GeneratedColumn<int>('color', aliasedName, false,
              type: DriftSqlType.int, requiredDuringInsert: true)
          .withConverter<Color>($CategoriesTable.$convertercolor);
  @override
  List<GeneratedColumn> get $columns => [id, name, color];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'categories';
  @override
  VerificationContext validateIntegrity(Insertable<Category> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    context.handle(_colorMeta, const VerificationResult.success());
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Category map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Category(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      color: $CategoriesTable.$convertercolor.fromSql(attachedDatabase
          .typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}color'])!),
    );
  }

  @override
  $CategoriesTable createAlias(String alias) {
    return $CategoriesTable(attachedDatabase, alias);
  }

  static TypeConverter<Color, int> $convertercolor = const ColorConverter();
}

class Category extends DataClass implements Insertable<Category> {
  final int id;
  final String name;
  final Color color;
  const Category({required this.id, required this.name, required this.color});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    {
      map['color'] =
          Variable<int>($CategoriesTable.$convertercolor.toSql(color));
    }
    return map;
  }

  CategoriesCompanion toCompanion(bool nullToAbsent) {
    return CategoriesCompanion(
      id: Value(id),
      name: Value(name),
      color: Value(color),
    );
  }

  factory Category.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Category(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      color: serializer.fromJson<Color>(json['color']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'color': serializer.toJson<Color>(color),
    };
  }

  Category copyWith({int? id, String? name, Color? color}) => Category(
        id: id ?? this.id,
        name: name ?? this.name,
        color: color ?? this.color,
      );
  Category copyWithCompanion(CategoriesCompanion data) {
    return Category(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      color: data.color.present ? data.color.value : this.color,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Category(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('color: $color')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, color);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Category &&
          other.id == this.id &&
          other.name == this.name &&
          other.color == this.color);
}

class CategoriesCompanion extends UpdateCompanion<Category> {
  final Value<int> id;
  final Value<String> name;
  final Value<Color> color;
  const CategoriesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.color = const Value.absent(),
  });
  CategoriesCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required Color color,
  })  : name = Value(name),
        color = Value(color);
  static Insertable<Category> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<int>? color,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (color != null) 'color': color,
    });
  }

  CategoriesCompanion copyWith(
      {Value<int>? id, Value<String>? name, Value<Color>? color}) {
    return CategoriesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      color: color ?? this.color,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (color.present) {
      map['color'] =
          Variable<int>($CategoriesTable.$convertercolor.toSql(color.value));
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CategoriesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('color: $color')
          ..write(')'))
        .toString();
  }
}

class $TodoEntriesTable extends TodoEntries
    with TableInfo<$TodoEntriesTable, TodoEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TodoEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _descriptionMeta =
      const VerificationMeta('description');
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
      'description', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _categoryMeta =
      const VerificationMeta('category');
  @override
  late final GeneratedColumn<int> category = GeneratedColumn<int>(
      'category', aliasedName, true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES categories (id)'));
  static const VerificationMeta _dueDateMeta =
      const VerificationMeta('dueDate');
  @override
  late final GeneratedColumn<DateTime> dueDate = GeneratedColumn<DateTime>(
      'due_date', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [id, description, category, dueDate];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'todo_entries';
  @override
  VerificationContext validateIntegrity(Insertable<TodoEntry> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('description')) {
      context.handle(
          _descriptionMeta,
          description.isAcceptableOrUnknown(
              data['description']!, _descriptionMeta));
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('category')) {
      context.handle(_categoryMeta,
          category.isAcceptableOrUnknown(data['category']!, _categoryMeta));
    }
    if (data.containsKey('due_date')) {
      context.handle(_dueDateMeta,
          dueDate.isAcceptableOrUnknown(data['due_date']!, _dueDateMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TodoEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TodoEntry(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      description: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}description'])!,
      category: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}category']),
      dueDate: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}due_date']),
    );
  }

  @override
  $TodoEntriesTable createAlias(String alias) {
    return $TodoEntriesTable(attachedDatabase, alias);
  }
}

class TodoEntry extends DataClass implements Insertable<TodoEntry> {
  final int id;
  final String description;
  final int? category;
  final DateTime? dueDate;
  const TodoEntry(
      {required this.id,
      required this.description,
      this.category,
      this.dueDate});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['description'] = Variable<String>(description);
    if (!nullToAbsent || category != null) {
      map['category'] = Variable<int>(category);
    }
    if (!nullToAbsent || dueDate != null) {
      map['due_date'] = Variable<DateTime>(dueDate);
    }
    return map;
  }

  TodoEntriesCompanion toCompanion(bool nullToAbsent) {
    return TodoEntriesCompanion(
      id: Value(id),
      description: Value(description),
      category: category == null && nullToAbsent
          ? const Value.absent()
          : Value(category),
      dueDate: dueDate == null && nullToAbsent
          ? const Value.absent()
          : Value(dueDate),
    );
  }

  factory TodoEntry.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TodoEntry(
      id: serializer.fromJson<int>(json['id']),
      description: serializer.fromJson<String>(json['description']),
      category: serializer.fromJson<int?>(json['category']),
      dueDate: serializer.fromJson<DateTime?>(json['dueDate']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'description': serializer.toJson<String>(description),
      'category': serializer.toJson<int?>(category),
      'dueDate': serializer.toJson<DateTime?>(dueDate),
    };
  }

  TodoEntry copyWith(
          {int? id,
          String? description,
          Value<int?> category = const Value.absent(),
          Value<DateTime?> dueDate = const Value.absent()}) =>
      TodoEntry(
        id: id ?? this.id,
        description: description ?? this.description,
        category: category.present ? category.value : this.category,
        dueDate: dueDate.present ? dueDate.value : this.dueDate,
      );
  TodoEntry copyWithCompanion(TodoEntriesCompanion data) {
    return TodoEntry(
      id: data.id.present ? data.id.value : this.id,
      description:
          data.description.present ? data.description.value : this.description,
      category: data.category.present ? data.category.value : this.category,
      dueDate: data.dueDate.present ? data.dueDate.value : this.dueDate,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TodoEntry(')
          ..write('id: $id, ')
          ..write('description: $description, ')
          ..write('category: $category, ')
          ..write('dueDate: $dueDate')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, description, category, dueDate);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TodoEntry &&
          other.id == this.id &&
          other.description == this.description &&
          other.category == this.category &&
          other.dueDate == this.dueDate);
}

class TodoEntriesCompanion extends UpdateCompanion<TodoEntry> {
  final Value<int> id;
  final Value<String> description;
  final Value<int?> category;
  final Value<DateTime?> dueDate;
  const TodoEntriesCompanion({
    this.id = const Value.absent(),
    this.description = const Value.absent(),
    this.category = const Value.absent(),
    this.dueDate = const Value.absent(),
  });
  TodoEntriesCompanion.insert({
    this.id = const Value.absent(),
    required String description,
    this.category = const Value.absent(),
    this.dueDate = const Value.absent(),
  }) : description = Value(description);
  static Insertable<TodoEntry> custom({
    Expression<int>? id,
    Expression<String>? description,
    Expression<int>? category,
    Expression<DateTime>? dueDate,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (description != null) 'description': description,
      if (category != null) 'category': category,
      if (dueDate != null) 'due_date': dueDate,
    });
  }

  TodoEntriesCompanion copyWith(
      {Value<int>? id,
      Value<String>? description,
      Value<int?>? category,
      Value<DateTime?>? dueDate}) {
    return TodoEntriesCompanion(
      id: id ?? this.id,
      description: description ?? this.description,
      category: category ?? this.category,
      dueDate: dueDate ?? this.dueDate,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (category.present) {
      map['category'] = Variable<int>(category.value);
    }
    if (dueDate.present) {
      map['due_date'] = Variable<DateTime>(dueDate.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TodoEntriesCompanion(')
          ..write('id: $id, ')
          ..write('description: $description, ')
          ..write('category: $category, ')
          ..write('dueDate: $dueDate')
          ..write(')'))
        .toString();
  }
}

class $PlaylistTable extends Playlist
    with TableInfo<$PlaylistTable, PlaylistEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PlaylistTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _numberOfSongsMeta =
      const VerificationMeta('numberOfSongs');
  @override
  late final GeneratedColumn<int> numberOfSongs = GeneratedColumn<int>(
      'number_of_songs', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<int> userId = GeneratedColumn<int>(
      'user_id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [id, name, numberOfSongs, userId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'playlist';
  @override
  VerificationContext validateIntegrity(Insertable<PlaylistEntity> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('number_of_songs')) {
      context.handle(
          _numberOfSongsMeta,
          numberOfSongs.isAcceptableOrUnknown(
              data['number_of_songs']!, _numberOfSongsMeta));
    } else if (isInserting) {
      context.missing(_numberOfSongsMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(_userIdMeta,
          userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta));
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PlaylistEntity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PlaylistEntity(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      numberOfSongs: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}number_of_songs'])!,
      userId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}user_id'])!,
    );
  }

  @override
  $PlaylistTable createAlias(String alias) {
    return $PlaylistTable(attachedDatabase, alias);
  }
}

class PlaylistCompanion extends UpdateCompanion<PlaylistEntity> {
  final Value<int> id;
  final Value<String> name;
  final Value<int> numberOfSongs;
  final Value<int> userId;
  const PlaylistCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.numberOfSongs = const Value.absent(),
    this.userId = const Value.absent(),
  });
  PlaylistCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required int numberOfSongs,
    required int userId,
  })  : name = Value(name),
        numberOfSongs = Value(numberOfSongs),
        userId = Value(userId);
  static Insertable<PlaylistEntity> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<int>? numberOfSongs,
    Expression<int>? userId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (numberOfSongs != null) 'number_of_songs': numberOfSongs,
      if (userId != null) 'user_id': userId,
    });
  }

  PlaylistCompanion copyWith(
      {Value<int>? id,
      Value<String>? name,
      Value<int>? numberOfSongs,
      Value<int>? userId}) {
    return PlaylistCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      numberOfSongs: numberOfSongs ?? this.numberOfSongs,
      userId: userId ?? this.userId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (numberOfSongs.present) {
      map['number_of_songs'] = Variable<int>(numberOfSongs.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<int>(userId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PlaylistCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('numberOfSongs: $numberOfSongs, ')
          ..write('userId: $userId')
          ..write(')'))
        .toString();
  }
}

class $LevelTable extends Level with TableInfo<$LevelTable, LevelEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LevelTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _levelNameMeta =
      const VerificationMeta('levelName');
  @override
  late final GeneratedColumn<String> levelName = GeneratedColumn<String>(
      'level_name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _levelImgMeta =
      const VerificationMeta('levelImg');
  @override
  late final GeneratedColumn<String> levelImg = GeneratedColumn<String>(
      'level_img', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _levelNoMeta =
      const VerificationMeta('levelNo');
  @override
  late final GeneratedColumn<int> levelNo = GeneratedColumn<int>(
      'level_no', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _isCurrentFlagMeta =
      const VerificationMeta('isCurrentFlag');
  @override
  late final GeneratedColumn<int> isCurrentFlag = GeneratedColumn<int>(
      'is_current_flag', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _isOpenFlagMeta =
      const VerificationMeta('isOpenFlag');
  @override
  late final GeneratedColumn<int> isOpenFlag = GeneratedColumn<int>(
      'is_open_flag', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [id, levelName, levelImg, levelNo, isCurrentFlag, isOpenFlag];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'level';
  @override
  VerificationContext validateIntegrity(Insertable<LevelEntity> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('level_name')) {
      context.handle(_levelNameMeta,
          levelName.isAcceptableOrUnknown(data['level_name']!, _levelNameMeta));
    } else if (isInserting) {
      context.missing(_levelNameMeta);
    }
    if (data.containsKey('level_img')) {
      context.handle(_levelImgMeta,
          levelImg.isAcceptableOrUnknown(data['level_img']!, _levelImgMeta));
    } else if (isInserting) {
      context.missing(_levelImgMeta);
    }
    if (data.containsKey('level_no')) {
      context.handle(_levelNoMeta,
          levelNo.isAcceptableOrUnknown(data['level_no']!, _levelNoMeta));
    } else if (isInserting) {
      context.missing(_levelNoMeta);
    }
    if (data.containsKey('is_current_flag')) {
      context.handle(
          _isCurrentFlagMeta,
          isCurrentFlag.isAcceptableOrUnknown(
              data['is_current_flag']!, _isCurrentFlagMeta));
    } else if (isInserting) {
      context.missing(_isCurrentFlagMeta);
    }
    if (data.containsKey('is_open_flag')) {
      context.handle(
          _isOpenFlagMeta,
          isOpenFlag.isAcceptableOrUnknown(
              data['is_open_flag']!, _isOpenFlagMeta));
    } else if (isInserting) {
      context.missing(_isOpenFlagMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LevelEntity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LevelEntity(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      levelName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}level_name'])!,
      levelNo: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}level_no'])!,
      levelImg: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}level_img'])!,
      isOpenFlag: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}is_open_flag'])!,
      isCurrentFlag: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}is_current_flag'])!,
    );
  }

  @override
  $LevelTable createAlias(String alias) {
    return $LevelTable(attachedDatabase, alias);
  }
}

class LevelCompanion extends UpdateCompanion<LevelEntity> {
  final Value<int> id;
  final Value<String> levelName;
  final Value<String> levelImg;
  final Value<int> levelNo;
  final Value<int> isCurrentFlag;
  final Value<int> isOpenFlag;
  const LevelCompanion({
    this.id = const Value.absent(),
    this.levelName = const Value.absent(),
    this.levelImg = const Value.absent(),
    this.levelNo = const Value.absent(),
    this.isCurrentFlag = const Value.absent(),
    this.isOpenFlag = const Value.absent(),
  });
  LevelCompanion.insert({
    this.id = const Value.absent(),
    required String levelName,
    required String levelImg,
    required int levelNo,
    required int isCurrentFlag,
    required int isOpenFlag,
  })  : levelName = Value(levelName),
        levelImg = Value(levelImg),
        levelNo = Value(levelNo),
        isCurrentFlag = Value(isCurrentFlag),
        isOpenFlag = Value(isOpenFlag);
  static Insertable<LevelEntity> custom({
    Expression<int>? id,
    Expression<String>? levelName,
    Expression<String>? levelImg,
    Expression<int>? levelNo,
    Expression<int>? isCurrentFlag,
    Expression<int>? isOpenFlag,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (levelName != null) 'level_name': levelName,
      if (levelImg != null) 'level_img': levelImg,
      if (levelNo != null) 'level_no': levelNo,
      if (isCurrentFlag != null) 'is_current_flag': isCurrentFlag,
      if (isOpenFlag != null) 'is_open_flag': isOpenFlag,
    });
  }

  LevelCompanion copyWith(
      {Value<int>? id,
      Value<String>? levelName,
      Value<String>? levelImg,
      Value<int>? levelNo,
      Value<int>? isCurrentFlag,
      Value<int>? isOpenFlag}) {
    return LevelCompanion(
      id: id ?? this.id,
      levelName: levelName ?? this.levelName,
      levelImg: levelImg ?? this.levelImg,
      levelNo: levelNo ?? this.levelNo,
      isCurrentFlag: isCurrentFlag ?? this.isCurrentFlag,
      isOpenFlag: isOpenFlag ?? this.isOpenFlag,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (levelName.present) {
      map['level_name'] = Variable<String>(levelName.value);
    }
    if (levelImg.present) {
      map['level_img'] = Variable<String>(levelImg.value);
    }
    if (levelNo.present) {
      map['level_no'] = Variable<int>(levelNo.value);
    }
    if (isCurrentFlag.present) {
      map['is_current_flag'] = Variable<int>(isCurrentFlag.value);
    }
    if (isOpenFlag.present) {
      map['is_open_flag'] = Variable<int>(isOpenFlag.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LevelCompanion(')
          ..write('id: $id, ')
          ..write('levelName: $levelName, ')
          ..write('levelImg: $levelImg, ')
          ..write('levelNo: $levelNo, ')
          ..write('isCurrentFlag: $isCurrentFlag, ')
          ..write('isOpenFlag: $isOpenFlag')
          ..write(')'))
        .toString();
  }
}

class $StageTable extends Stage with TableInfo<$StageTable, StageEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StageTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _stageNameMeta =
      const VerificationMeta('stageName');
  @override
  late final GeneratedColumn<String> stageName = GeneratedColumn<String>(
      'stage_name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _stageDescMeta =
      const VerificationMeta('stageDesc');
  @override
  late final GeneratedColumn<String> stageDesc = GeneratedColumn<String>(
      'stage_desc', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _stageImgMeta =
      const VerificationMeta('stageImg');
  @override
  late final GeneratedColumn<String> stageImg = GeneratedColumn<String>(
      'stage_img', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _stageNoMeta =
      const VerificationMeta('stageNo');
  @override
  late final GeneratedColumn<int> stageNo = GeneratedColumn<int>(
      'stage_no', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _stageTypeMeta =
      const VerificationMeta('stageType');
  @override
  late final GeneratedColumn<int> stageType = GeneratedColumn<int>(
      'stage_type', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _starsGradeMeta =
      const VerificationMeta('starsGrade');
  @override
  late final GeneratedColumn<double> starsGrade = GeneratedColumn<double>(
      'stars_grade', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _isDoneFlagMeta =
      const VerificationMeta('isDoneFlag');
  @override
  late final GeneratedColumn<int> isDoneFlag = GeneratedColumn<int>(
      'is_done_flag', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _isOpenFlagMeta =
      const VerificationMeta('isOpenFlag');
  @override
  late final GeneratedColumn<int> isOpenFlag = GeneratedColumn<int>(
      'is_open_flag', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _levelIdMeta =
      const VerificationMeta('levelId');
  @override
  late final GeneratedColumn<int> levelId = GeneratedColumn<int>(
      'level_id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _isLastStageMeta =
      const VerificationMeta('isLastStage');
  @override
  late final GeneratedColumn<bool> isLastStage = GeneratedColumn<bool>(
      'is_last_stage', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("is_last_stage" IN (0, 1))'));
  @override
  List<GeneratedColumn> get $columns => [
        id,
        stageName,
        stageDesc,
        stageImg,
        stageNo,
        stageType,
        starsGrade,
        isDoneFlag,
        isOpenFlag,
        levelId,
        isLastStage
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'stage';
  @override
  VerificationContext validateIntegrity(Insertable<StageEntity> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('stage_name')) {
      context.handle(_stageNameMeta,
          stageName.isAcceptableOrUnknown(data['stage_name']!, _stageNameMeta));
    } else if (isInserting) {
      context.missing(_stageNameMeta);
    }
    if (data.containsKey('stage_desc')) {
      context.handle(_stageDescMeta,
          stageDesc.isAcceptableOrUnknown(data['stage_desc']!, _stageDescMeta));
    } else if (isInserting) {
      context.missing(_stageDescMeta);
    }
    if (data.containsKey('stage_img')) {
      context.handle(_stageImgMeta,
          stageImg.isAcceptableOrUnknown(data['stage_img']!, _stageImgMeta));
    } else if (isInserting) {
      context.missing(_stageImgMeta);
    }
    if (data.containsKey('stage_no')) {
      context.handle(_stageNoMeta,
          stageNo.isAcceptableOrUnknown(data['stage_no']!, _stageNoMeta));
    } else if (isInserting) {
      context.missing(_stageNoMeta);
    }
    if (data.containsKey('stage_type')) {
      context.handle(_stageTypeMeta,
          stageType.isAcceptableOrUnknown(data['stage_type']!, _stageTypeMeta));
    } else if (isInserting) {
      context.missing(_stageTypeMeta);
    }
    if (data.containsKey('stars_grade')) {
      context.handle(
          _starsGradeMeta,
          starsGrade.isAcceptableOrUnknown(
              data['stars_grade']!, _starsGradeMeta));
    } else if (isInserting) {
      context.missing(_starsGradeMeta);
    }
    if (data.containsKey('is_done_flag')) {
      context.handle(
          _isDoneFlagMeta,
          isDoneFlag.isAcceptableOrUnknown(
              data['is_done_flag']!, _isDoneFlagMeta));
    } else if (isInserting) {
      context.missing(_isDoneFlagMeta);
    }
    if (data.containsKey('is_open_flag')) {
      context.handle(
          _isOpenFlagMeta,
          isOpenFlag.isAcceptableOrUnknown(
              data['is_open_flag']!, _isOpenFlagMeta));
    } else if (isInserting) {
      context.missing(_isOpenFlagMeta);
    }
    if (data.containsKey('level_id')) {
      context.handle(_levelIdMeta,
          levelId.isAcceptableOrUnknown(data['level_id']!, _levelIdMeta));
    } else if (isInserting) {
      context.missing(_levelIdMeta);
    }
    if (data.containsKey('is_last_stage')) {
      context.handle(
          _isLastStageMeta,
          isLastStage.isAcceptableOrUnknown(
              data['is_last_stage']!, _isLastStageMeta));
    } else if (isInserting) {
      context.missing(_isLastStageMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  StageEntity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StageEntity(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      stageNo: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}stage_no'])!,
      stageType: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}stage_type'])!,
      stageName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}stage_name'])!,
      stageDesc: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}stage_desc'])!,
      stageImg: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}stage_img'])!,
      starsGrade: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}stars_grade'])!,
      isOpenFlag: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}is_open_flag'])!,
      isDoneFlag: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}is_done_flag'])!,
      levelId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}level_id'])!,
      isLastStage: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_last_stage'])!,
    );
  }

  @override
  $StageTable createAlias(String alias) {
    return $StageTable(attachedDatabase, alias);
  }
}

class StageCompanion extends UpdateCompanion<StageEntity> {
  final Value<int> id;
  final Value<String> stageName;
  final Value<String> stageDesc;
  final Value<String> stageImg;
  final Value<int> stageNo;
  final Value<int> stageType;
  final Value<double> starsGrade;
  final Value<int> isDoneFlag;
  final Value<int> isOpenFlag;
  final Value<int> levelId;
  final Value<bool> isLastStage;
  const StageCompanion({
    this.id = const Value.absent(),
    this.stageName = const Value.absent(),
    this.stageDesc = const Value.absent(),
    this.stageImg = const Value.absent(),
    this.stageNo = const Value.absent(),
    this.stageType = const Value.absent(),
    this.starsGrade = const Value.absent(),
    this.isDoneFlag = const Value.absent(),
    this.isOpenFlag = const Value.absent(),
    this.levelId = const Value.absent(),
    this.isLastStage = const Value.absent(),
  });
  StageCompanion.insert({
    this.id = const Value.absent(),
    required String stageName,
    required String stageDesc,
    required String stageImg,
    required int stageNo,
    required int stageType,
    required double starsGrade,
    required int isDoneFlag,
    required int isOpenFlag,
    required int levelId,
    required bool isLastStage,
  })  : stageName = Value(stageName),
        stageDesc = Value(stageDesc),
        stageImg = Value(stageImg),
        stageNo = Value(stageNo),
        stageType = Value(stageType),
        starsGrade = Value(starsGrade),
        isDoneFlag = Value(isDoneFlag),
        isOpenFlag = Value(isOpenFlag),
        levelId = Value(levelId),
        isLastStage = Value(isLastStage);
  static Insertable<StageEntity> custom({
    Expression<int>? id,
    Expression<String>? stageName,
    Expression<String>? stageDesc,
    Expression<String>? stageImg,
    Expression<int>? stageNo,
    Expression<int>? stageType,
    Expression<double>? starsGrade,
    Expression<int>? isDoneFlag,
    Expression<int>? isOpenFlag,
    Expression<int>? levelId,
    Expression<bool>? isLastStage,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (stageName != null) 'stage_name': stageName,
      if (stageDesc != null) 'stage_desc': stageDesc,
      if (stageImg != null) 'stage_img': stageImg,
      if (stageNo != null) 'stage_no': stageNo,
      if (stageType != null) 'stage_type': stageType,
      if (starsGrade != null) 'stars_grade': starsGrade,
      if (isDoneFlag != null) 'is_done_flag': isDoneFlag,
      if (isOpenFlag != null) 'is_open_flag': isOpenFlag,
      if (levelId != null) 'level_id': levelId,
      if (isLastStage != null) 'is_last_stage': isLastStage,
    });
  }

  StageCompanion copyWith(
      {Value<int>? id,
      Value<String>? stageName,
      Value<String>? stageDesc,
      Value<String>? stageImg,
      Value<int>? stageNo,
      Value<int>? stageType,
      Value<double>? starsGrade,
      Value<int>? isDoneFlag,
      Value<int>? isOpenFlag,
      Value<int>? levelId,
      Value<bool>? isLastStage}) {
    return StageCompanion(
      id: id ?? this.id,
      stageName: stageName ?? this.stageName,
      stageDesc: stageDesc ?? this.stageDesc,
      stageImg: stageImg ?? this.stageImg,
      stageNo: stageNo ?? this.stageNo,
      stageType: stageType ?? this.stageType,
      starsGrade: starsGrade ?? this.starsGrade,
      isDoneFlag: isDoneFlag ?? this.isDoneFlag,
      isOpenFlag: isOpenFlag ?? this.isOpenFlag,
      levelId: levelId ?? this.levelId,
      isLastStage: isLastStage ?? this.isLastStage,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (stageName.present) {
      map['stage_name'] = Variable<String>(stageName.value);
    }
    if (stageDesc.present) {
      map['stage_desc'] = Variable<String>(stageDesc.value);
    }
    if (stageImg.present) {
      map['stage_img'] = Variable<String>(stageImg.value);
    }
    if (stageNo.present) {
      map['stage_no'] = Variable<int>(stageNo.value);
    }
    if (stageType.present) {
      map['stage_type'] = Variable<int>(stageType.value);
    }
    if (starsGrade.present) {
      map['stars_grade'] = Variable<double>(starsGrade.value);
    }
    if (isDoneFlag.present) {
      map['is_done_flag'] = Variable<int>(isDoneFlag.value);
    }
    if (isOpenFlag.present) {
      map['is_open_flag'] = Variable<int>(isOpenFlag.value);
    }
    if (levelId.present) {
      map['level_id'] = Variable<int>(levelId.value);
    }
    if (isLastStage.present) {
      map['is_last_stage'] = Variable<bool>(isLastStage.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StageCompanion(')
          ..write('id: $id, ')
          ..write('stageName: $stageName, ')
          ..write('stageDesc: $stageDesc, ')
          ..write('stageImg: $stageImg, ')
          ..write('stageNo: $stageNo, ')
          ..write('stageType: $stageType, ')
          ..write('starsGrade: $starsGrade, ')
          ..write('isDoneFlag: $isDoneFlag, ')
          ..write('isOpenFlag: $isOpenFlag, ')
          ..write('levelId: $levelId, ')
          ..write('isLastStage: $isLastStage')
          ..write(')'))
        .toString();
  }
}

class $LearningTable extends Learning
    with TableInfo<$LearningTable, LearningEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LearningTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _learningNoMeta =
      const VerificationMeta('learningNo');
  @override
  late final GeneratedColumn<int> learningNo = GeneratedColumn<int>(
      'learning_no', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _learningNameMeta =
      const VerificationMeta('learningName');
  @override
  late final GeneratedColumn<String> learningName = GeneratedColumn<String>(
      'learning_name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _learningDescMeta =
      const VerificationMeta('learningDesc');
  @override
  late final GeneratedColumn<String> learningDesc = GeneratedColumn<String>(
      'learning_desc', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _learningValueMeta =
      const VerificationMeta('learningValue');
  @override
  late final GeneratedColumn<String> learningValue = GeneratedColumn<String>(
      'learning_value', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _signLangImgMeta =
      const VerificationMeta('signLangImg');
  @override
  late final GeneratedColumn<String> signLangImg = GeneratedColumn<String>(
      'sign_lang_img', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _learningImgMeta =
      const VerificationMeta('learningImg');
  @override
  late final GeneratedColumn<String> learningImg = GeneratedColumn<String>(
      'learning_img', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _starsGradeMeta =
      const VerificationMeta('starsGrade');
  @override
  late final GeneratedColumn<double> starsGrade = GeneratedColumn<double>(
      'stars_grade', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _stageNoMeta =
      const VerificationMeta('stageNo');
  @override
  late final GeneratedColumn<int> stageNo = GeneratedColumn<int>(
      'stage_no', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        learningNo,
        learningName,
        learningDesc,
        learningValue,
        signLangImg,
        learningImg,
        starsGrade,
        stageNo
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'learning';
  @override
  VerificationContext validateIntegrity(Insertable<LearningEntity> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('learning_no')) {
      context.handle(
          _learningNoMeta,
          learningNo.isAcceptableOrUnknown(
              data['learning_no']!, _learningNoMeta));
    } else if (isInserting) {
      context.missing(_learningNoMeta);
    }
    if (data.containsKey('learning_name')) {
      context.handle(
          _learningNameMeta,
          learningName.isAcceptableOrUnknown(
              data['learning_name']!, _learningNameMeta));
    } else if (isInserting) {
      context.missing(_learningNameMeta);
    }
    if (data.containsKey('learning_desc')) {
      context.handle(
          _learningDescMeta,
          learningDesc.isAcceptableOrUnknown(
              data['learning_desc']!, _learningDescMeta));
    } else if (isInserting) {
      context.missing(_learningDescMeta);
    }
    if (data.containsKey('learning_value')) {
      context.handle(
          _learningValueMeta,
          learningValue.isAcceptableOrUnknown(
              data['learning_value']!, _learningValueMeta));
    } else if (isInserting) {
      context.missing(_learningValueMeta);
    }
    if (data.containsKey('sign_lang_img')) {
      context.handle(
          _signLangImgMeta,
          signLangImg.isAcceptableOrUnknown(
              data['sign_lang_img']!, _signLangImgMeta));
    } else if (isInserting) {
      context.missing(_signLangImgMeta);
    }
    if (data.containsKey('learning_img')) {
      context.handle(
          _learningImgMeta,
          learningImg.isAcceptableOrUnknown(
              data['learning_img']!, _learningImgMeta));
    } else if (isInserting) {
      context.missing(_learningImgMeta);
    }
    if (data.containsKey('stars_grade')) {
      context.handle(
          _starsGradeMeta,
          starsGrade.isAcceptableOrUnknown(
              data['stars_grade']!, _starsGradeMeta));
    } else if (isInserting) {
      context.missing(_starsGradeMeta);
    }
    if (data.containsKey('stage_no')) {
      context.handle(_stageNoMeta,
          stageNo.isAcceptableOrUnknown(data['stage_no']!, _stageNoMeta));
    } else if (isInserting) {
      context.missing(_stageNoMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LearningEntity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LearningEntity(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      learningNo: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}learning_no'])!,
      learningName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}learning_name'])!,
      learningDesc: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}learning_desc'])!,
      learningImg: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}learning_img'])!,
      starsGrade: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}stars_grade'])!,
      learningValue: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}learning_value'])!,
      signLangImg: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sign_lang_img'])!,
      stageNo: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}stage_no'])!,
    );
  }

  @override
  $LearningTable createAlias(String alias) {
    return $LearningTable(attachedDatabase, alias);
  }
}

class LearningCompanion extends UpdateCompanion<LearningEntity> {
  final Value<int> id;
  final Value<int> learningNo;
  final Value<String> learningName;
  final Value<String> learningDesc;
  final Value<String> learningValue;
  final Value<String> signLangImg;
  final Value<String> learningImg;
  final Value<double> starsGrade;
  final Value<int> stageNo;
  const LearningCompanion({
    this.id = const Value.absent(),
    this.learningNo = const Value.absent(),
    this.learningName = const Value.absent(),
    this.learningDesc = const Value.absent(),
    this.learningValue = const Value.absent(),
    this.signLangImg = const Value.absent(),
    this.learningImg = const Value.absent(),
    this.starsGrade = const Value.absent(),
    this.stageNo = const Value.absent(),
  });
  LearningCompanion.insert({
    this.id = const Value.absent(),
    required int learningNo,
    required String learningName,
    required String learningDesc,
    required String learningValue,
    required String signLangImg,
    required String learningImg,
    required double starsGrade,
    required int stageNo,
  })  : learningNo = Value(learningNo),
        learningName = Value(learningName),
        learningDesc = Value(learningDesc),
        learningValue = Value(learningValue),
        signLangImg = Value(signLangImg),
        learningImg = Value(learningImg),
        starsGrade = Value(starsGrade),
        stageNo = Value(stageNo);
  static Insertable<LearningEntity> custom({
    Expression<int>? id,
    Expression<int>? learningNo,
    Expression<String>? learningName,
    Expression<String>? learningDesc,
    Expression<String>? learningValue,
    Expression<String>? signLangImg,
    Expression<String>? learningImg,
    Expression<double>? starsGrade,
    Expression<int>? stageNo,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (learningNo != null) 'learning_no': learningNo,
      if (learningName != null) 'learning_name': learningName,
      if (learningDesc != null) 'learning_desc': learningDesc,
      if (learningValue != null) 'learning_value': learningValue,
      if (signLangImg != null) 'sign_lang_img': signLangImg,
      if (learningImg != null) 'learning_img': learningImg,
      if (starsGrade != null) 'stars_grade': starsGrade,
      if (stageNo != null) 'stage_no': stageNo,
    });
  }

  LearningCompanion copyWith(
      {Value<int>? id,
      Value<int>? learningNo,
      Value<String>? learningName,
      Value<String>? learningDesc,
      Value<String>? learningValue,
      Value<String>? signLangImg,
      Value<String>? learningImg,
      Value<double>? starsGrade,
      Value<int>? stageNo}) {
    return LearningCompanion(
      id: id ?? this.id,
      learningNo: learningNo ?? this.learningNo,
      learningName: learningName ?? this.learningName,
      learningDesc: learningDesc ?? this.learningDesc,
      learningValue: learningValue ?? this.learningValue,
      signLangImg: signLangImg ?? this.signLangImg,
      learningImg: learningImg ?? this.learningImg,
      starsGrade: starsGrade ?? this.starsGrade,
      stageNo: stageNo ?? this.stageNo,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (learningNo.present) {
      map['learning_no'] = Variable<int>(learningNo.value);
    }
    if (learningName.present) {
      map['learning_name'] = Variable<String>(learningName.value);
    }
    if (learningDesc.present) {
      map['learning_desc'] = Variable<String>(learningDesc.value);
    }
    if (learningValue.present) {
      map['learning_value'] = Variable<String>(learningValue.value);
    }
    if (signLangImg.present) {
      map['sign_lang_img'] = Variable<String>(signLangImg.value);
    }
    if (learningImg.present) {
      map['learning_img'] = Variable<String>(learningImg.value);
    }
    if (starsGrade.present) {
      map['stars_grade'] = Variable<double>(starsGrade.value);
    }
    if (stageNo.present) {
      map['stage_no'] = Variable<int>(stageNo.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LearningCompanion(')
          ..write('id: $id, ')
          ..write('learningNo: $learningNo, ')
          ..write('learningName: $learningName, ')
          ..write('learningDesc: $learningDesc, ')
          ..write('learningValue: $learningValue, ')
          ..write('signLangImg: $signLangImg, ')
          ..write('learningImg: $learningImg, ')
          ..write('starsGrade: $starsGrade, ')
          ..write('stageNo: $stageNo')
          ..write(')'))
        .toString();
  }
}

class $QuizTable extends Quiz with TableInfo<$QuizTable, QuizEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $QuizTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _quizNoMeta = const VerificationMeta('quizNo');
  @override
  late final GeneratedColumn<int> quizNo = GeneratedColumn<int>(
      'quiz_no', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _questionsCountMeta =
      const VerificationMeta('questionsCount');
  @override
  late final GeneratedColumn<int> questionsCount = GeneratedColumn<int>(
      'questions_count', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _quizNameMeta =
      const VerificationMeta('quizName');
  @override
  late final GeneratedColumn<String> quizName = GeneratedColumn<String>(
      'quiz_name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _quizImgMeta =
      const VerificationMeta('quizImg');
  @override
  late final GeneratedColumn<String> quizImg = GeneratedColumn<String>(
      'quiz_img', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _starsGradeMeta =
      const VerificationMeta('starsGrade');
  @override
  late final GeneratedColumn<double> starsGrade = GeneratedColumn<double>(
      'stars_grade', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _stageNoMeta =
      const VerificationMeta('stageNo');
  @override
  late final GeneratedColumn<int> stageNo = GeneratedColumn<int>(
      'stage_no', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [id, quizNo, questionsCount, quizName, quizImg, starsGrade, stageNo];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'quiz';
  @override
  VerificationContext validateIntegrity(Insertable<QuizEntity> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('quiz_no')) {
      context.handle(_quizNoMeta,
          quizNo.isAcceptableOrUnknown(data['quiz_no']!, _quizNoMeta));
    } else if (isInserting) {
      context.missing(_quizNoMeta);
    }
    if (data.containsKey('questions_count')) {
      context.handle(
          _questionsCountMeta,
          questionsCount.isAcceptableOrUnknown(
              data['questions_count']!, _questionsCountMeta));
    } else if (isInserting) {
      context.missing(_questionsCountMeta);
    }
    if (data.containsKey('quiz_name')) {
      context.handle(_quizNameMeta,
          quizName.isAcceptableOrUnknown(data['quiz_name']!, _quizNameMeta));
    } else if (isInserting) {
      context.missing(_quizNameMeta);
    }
    if (data.containsKey('quiz_img')) {
      context.handle(_quizImgMeta,
          quizImg.isAcceptableOrUnknown(data['quiz_img']!, _quizImgMeta));
    } else if (isInserting) {
      context.missing(_quizImgMeta);
    }
    if (data.containsKey('stars_grade')) {
      context.handle(
          _starsGradeMeta,
          starsGrade.isAcceptableOrUnknown(
              data['stars_grade']!, _starsGradeMeta));
    } else if (isInserting) {
      context.missing(_starsGradeMeta);
    }
    if (data.containsKey('stage_no')) {
      context.handle(_stageNoMeta,
          stageNo.isAcceptableOrUnknown(data['stage_no']!, _stageNoMeta));
    } else if (isInserting) {
      context.missing(_stageNoMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  QuizEntity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return QuizEntity(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      quizNo: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}quiz_no'])!,
      questionsCount: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}questions_count'])!,
      quizName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}quiz_name'])!,
      quizImg: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}quiz_img'])!,
      starsGrade: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}stars_grade'])!,
      stageNo: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}stage_no'])!,
    );
  }

  @override
  $QuizTable createAlias(String alias) {
    return $QuizTable(attachedDatabase, alias);
  }
}

class QuizCompanion extends UpdateCompanion<QuizEntity> {
  final Value<int> id;
  final Value<int> quizNo;
  final Value<int> questionsCount;
  final Value<String> quizName;
  final Value<String> quizImg;
  final Value<double> starsGrade;
  final Value<int> stageNo;
  const QuizCompanion({
    this.id = const Value.absent(),
    this.quizNo = const Value.absent(),
    this.questionsCount = const Value.absent(),
    this.quizName = const Value.absent(),
    this.quizImg = const Value.absent(),
    this.starsGrade = const Value.absent(),
    this.stageNo = const Value.absent(),
  });
  QuizCompanion.insert({
    this.id = const Value.absent(),
    required int quizNo,
    required int questionsCount,
    required String quizName,
    required String quizImg,
    required double starsGrade,
    required int stageNo,
  })  : quizNo = Value(quizNo),
        questionsCount = Value(questionsCount),
        quizName = Value(quizName),
        quizImg = Value(quizImg),
        starsGrade = Value(starsGrade),
        stageNo = Value(stageNo);
  static Insertable<QuizEntity> custom({
    Expression<int>? id,
    Expression<int>? quizNo,
    Expression<int>? questionsCount,
    Expression<String>? quizName,
    Expression<String>? quizImg,
    Expression<double>? starsGrade,
    Expression<int>? stageNo,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (quizNo != null) 'quiz_no': quizNo,
      if (questionsCount != null) 'questions_count': questionsCount,
      if (quizName != null) 'quiz_name': quizName,
      if (quizImg != null) 'quiz_img': quizImg,
      if (starsGrade != null) 'stars_grade': starsGrade,
      if (stageNo != null) 'stage_no': stageNo,
    });
  }

  QuizCompanion copyWith(
      {Value<int>? id,
      Value<int>? quizNo,
      Value<int>? questionsCount,
      Value<String>? quizName,
      Value<String>? quizImg,
      Value<double>? starsGrade,
      Value<int>? stageNo}) {
    return QuizCompanion(
      id: id ?? this.id,
      quizNo: quizNo ?? this.quizNo,
      questionsCount: questionsCount ?? this.questionsCount,
      quizName: quizName ?? this.quizName,
      quizImg: quizImg ?? this.quizImg,
      starsGrade: starsGrade ?? this.starsGrade,
      stageNo: stageNo ?? this.stageNo,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (quizNo.present) {
      map['quiz_no'] = Variable<int>(quizNo.value);
    }
    if (questionsCount.present) {
      map['questions_count'] = Variable<int>(questionsCount.value);
    }
    if (quizName.present) {
      map['quiz_name'] = Variable<String>(quizName.value);
    }
    if (quizImg.present) {
      map['quiz_img'] = Variable<String>(quizImg.value);
    }
    if (starsGrade.present) {
      map['stars_grade'] = Variable<double>(starsGrade.value);
    }
    if (stageNo.present) {
      map['stage_no'] = Variable<int>(stageNo.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('QuizCompanion(')
          ..write('id: $id, ')
          ..write('quizNo: $quizNo, ')
          ..write('questionsCount: $questionsCount, ')
          ..write('quizName: $quizName, ')
          ..write('quizImg: $quizImg, ')
          ..write('starsGrade: $starsGrade, ')
          ..write('stageNo: $stageNo')
          ..write(')'))
        .toString();
  }
}

class $QuestionTable extends Question
    with TableInfo<$QuestionTable, QuestionEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $QuestionTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _questionNoMeta =
      const VerificationMeta('questionNo');
  @override
  late final GeneratedColumn<int> questionNo = GeneratedColumn<int>(
      'question_no', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _questionTypeMeta =
      const VerificationMeta('questionType');
  @override
  late final GeneratedColumn<int> questionType = GeneratedColumn<int>(
      'question_type', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _questionNameMeta =
      const VerificationMeta('questionName');
  @override
  late final GeneratedColumn<String> questionName = GeneratedColumn<String>(
      'question_name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _questionDescMeta =
      const VerificationMeta('questionDesc');
  @override
  late final GeneratedColumn<String> questionDesc = GeneratedColumn<String>(
      'question_desc', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _questionImgMeta =
      const VerificationMeta('questionImg');
  @override
  late final GeneratedColumn<String> questionImg = GeneratedColumn<String>(
      'question_img', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _correctValueMeta =
      const VerificationMeta('correctValue');
  @override
  late final GeneratedColumn<String> correctValue = GeneratedColumn<String>(
      'correct_value', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _starsGradeMeta =
      const VerificationMeta('starsGrade');
  @override
  late final GeneratedColumn<double> starsGrade = GeneratedColumn<double>(
      'stars_grade', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _isDoneFlagMeta =
      const VerificationMeta('isDoneFlag');
  @override
  late final GeneratedColumn<int> isDoneFlag = GeneratedColumn<int>(
      'is_done_flag', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _isOpenFlagMeta =
      const VerificationMeta('isOpenFlag');
  @override
  late final GeneratedColumn<int> isOpenFlag = GeneratedColumn<int>(
      'is_open_flag', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _quizNoMeta = const VerificationMeta('quizNo');
  @override
  late final GeneratedColumn<int> quizNo = GeneratedColumn<int>(
      'quiz_no', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        questionNo,
        questionType,
        questionName,
        questionDesc,
        questionImg,
        correctValue,
        starsGrade,
        isDoneFlag,
        isOpenFlag,
        quizNo
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'question';
  @override
  VerificationContext validateIntegrity(Insertable<QuestionEntity> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('question_no')) {
      context.handle(
          _questionNoMeta,
          questionNo.isAcceptableOrUnknown(
              data['question_no']!, _questionNoMeta));
    } else if (isInserting) {
      context.missing(_questionNoMeta);
    }
    if (data.containsKey('question_type')) {
      context.handle(
          _questionTypeMeta,
          questionType.isAcceptableOrUnknown(
              data['question_type']!, _questionTypeMeta));
    } else if (isInserting) {
      context.missing(_questionTypeMeta);
    }
    if (data.containsKey('question_name')) {
      context.handle(
          _questionNameMeta,
          questionName.isAcceptableOrUnknown(
              data['question_name']!, _questionNameMeta));
    } else if (isInserting) {
      context.missing(_questionNameMeta);
    }
    if (data.containsKey('question_desc')) {
      context.handle(
          _questionDescMeta,
          questionDesc.isAcceptableOrUnknown(
              data['question_desc']!, _questionDescMeta));
    } else if (isInserting) {
      context.missing(_questionDescMeta);
    }
    if (data.containsKey('question_img')) {
      context.handle(
          _questionImgMeta,
          questionImg.isAcceptableOrUnknown(
              data['question_img']!, _questionImgMeta));
    } else if (isInserting) {
      context.missing(_questionImgMeta);
    }
    if (data.containsKey('correct_value')) {
      context.handle(
          _correctValueMeta,
          correctValue.isAcceptableOrUnknown(
              data['correct_value']!, _correctValueMeta));
    } else if (isInserting) {
      context.missing(_correctValueMeta);
    }
    if (data.containsKey('stars_grade')) {
      context.handle(
          _starsGradeMeta,
          starsGrade.isAcceptableOrUnknown(
              data['stars_grade']!, _starsGradeMeta));
    } else if (isInserting) {
      context.missing(_starsGradeMeta);
    }
    if (data.containsKey('is_done_flag')) {
      context.handle(
          _isDoneFlagMeta,
          isDoneFlag.isAcceptableOrUnknown(
              data['is_done_flag']!, _isDoneFlagMeta));
    } else if (isInserting) {
      context.missing(_isDoneFlagMeta);
    }
    if (data.containsKey('is_open_flag')) {
      context.handle(
          _isOpenFlagMeta,
          isOpenFlag.isAcceptableOrUnknown(
              data['is_open_flag']!, _isOpenFlagMeta));
    } else if (isInserting) {
      context.missing(_isOpenFlagMeta);
    }
    if (data.containsKey('quiz_no')) {
      context.handle(_quizNoMeta,
          quizNo.isAcceptableOrUnknown(data['quiz_no']!, _quizNoMeta));
    } else if (isInserting) {
      context.missing(_quizNoMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  QuestionEntity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return QuestionEntity(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      questionNo: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}question_no'])!,
      questionType: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}question_type'])!,
      questionName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}question_name'])!,
      questionDesc: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}question_desc'])!,
      questionImg: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}question_img'])!,
      correctValue: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}correct_value'])!,
      starsGrade: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}stars_grade'])!,
      isOpenFlag: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}is_open_flag'])!,
      isDoneFlag: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}is_done_flag'])!,
      quizNo: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}quiz_no'])!,
    );
  }

  @override
  $QuestionTable createAlias(String alias) {
    return $QuestionTable(attachedDatabase, alias);
  }
}

class QuestionCompanion extends UpdateCompanion<QuestionEntity> {
  final Value<int> id;
  final Value<int> questionNo;
  final Value<int> questionType;
  final Value<String> questionName;
  final Value<String> questionDesc;
  final Value<String> questionImg;
  final Value<String> correctValue;
  final Value<double> starsGrade;
  final Value<int> isDoneFlag;
  final Value<int> isOpenFlag;
  final Value<int> quizNo;
  const QuestionCompanion({
    this.id = const Value.absent(),
    this.questionNo = const Value.absent(),
    this.questionType = const Value.absent(),
    this.questionName = const Value.absent(),
    this.questionDesc = const Value.absent(),
    this.questionImg = const Value.absent(),
    this.correctValue = const Value.absent(),
    this.starsGrade = const Value.absent(),
    this.isDoneFlag = const Value.absent(),
    this.isOpenFlag = const Value.absent(),
    this.quizNo = const Value.absent(),
  });
  QuestionCompanion.insert({
    this.id = const Value.absent(),
    required int questionNo,
    required int questionType,
    required String questionName,
    required String questionDesc,
    required String questionImg,
    required String correctValue,
    required double starsGrade,
    required int isDoneFlag,
    required int isOpenFlag,
    required int quizNo,
  })  : questionNo = Value(questionNo),
        questionType = Value(questionType),
        questionName = Value(questionName),
        questionDesc = Value(questionDesc),
        questionImg = Value(questionImg),
        correctValue = Value(correctValue),
        starsGrade = Value(starsGrade),
        isDoneFlag = Value(isDoneFlag),
        isOpenFlag = Value(isOpenFlag),
        quizNo = Value(quizNo);
  static Insertable<QuestionEntity> custom({
    Expression<int>? id,
    Expression<int>? questionNo,
    Expression<int>? questionType,
    Expression<String>? questionName,
    Expression<String>? questionDesc,
    Expression<String>? questionImg,
    Expression<String>? correctValue,
    Expression<double>? starsGrade,
    Expression<int>? isDoneFlag,
    Expression<int>? isOpenFlag,
    Expression<int>? quizNo,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (questionNo != null) 'question_no': questionNo,
      if (questionType != null) 'question_type': questionType,
      if (questionName != null) 'question_name': questionName,
      if (questionDesc != null) 'question_desc': questionDesc,
      if (questionImg != null) 'question_img': questionImg,
      if (correctValue != null) 'correct_value': correctValue,
      if (starsGrade != null) 'stars_grade': starsGrade,
      if (isDoneFlag != null) 'is_done_flag': isDoneFlag,
      if (isOpenFlag != null) 'is_open_flag': isOpenFlag,
      if (quizNo != null) 'quiz_no': quizNo,
    });
  }

  QuestionCompanion copyWith(
      {Value<int>? id,
      Value<int>? questionNo,
      Value<int>? questionType,
      Value<String>? questionName,
      Value<String>? questionDesc,
      Value<String>? questionImg,
      Value<String>? correctValue,
      Value<double>? starsGrade,
      Value<int>? isDoneFlag,
      Value<int>? isOpenFlag,
      Value<int>? quizNo}) {
    return QuestionCompanion(
      id: id ?? this.id,
      questionNo: questionNo ?? this.questionNo,
      questionType: questionType ?? this.questionType,
      questionName: questionName ?? this.questionName,
      questionDesc: questionDesc ?? this.questionDesc,
      questionImg: questionImg ?? this.questionImg,
      correctValue: correctValue ?? this.correctValue,
      starsGrade: starsGrade ?? this.starsGrade,
      isDoneFlag: isDoneFlag ?? this.isDoneFlag,
      isOpenFlag: isOpenFlag ?? this.isOpenFlag,
      quizNo: quizNo ?? this.quizNo,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (questionNo.present) {
      map['question_no'] = Variable<int>(questionNo.value);
    }
    if (questionType.present) {
      map['question_type'] = Variable<int>(questionType.value);
    }
    if (questionName.present) {
      map['question_name'] = Variable<String>(questionName.value);
    }
    if (questionDesc.present) {
      map['question_desc'] = Variable<String>(questionDesc.value);
    }
    if (questionImg.present) {
      map['question_img'] = Variable<String>(questionImg.value);
    }
    if (correctValue.present) {
      map['correct_value'] = Variable<String>(correctValue.value);
    }
    if (starsGrade.present) {
      map['stars_grade'] = Variable<double>(starsGrade.value);
    }
    if (isDoneFlag.present) {
      map['is_done_flag'] = Variable<int>(isDoneFlag.value);
    }
    if (isOpenFlag.present) {
      map['is_open_flag'] = Variable<int>(isOpenFlag.value);
    }
    if (quizNo.present) {
      map['quiz_no'] = Variable<int>(quizNo.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('QuestionCompanion(')
          ..write('id: $id, ')
          ..write('questionNo: $questionNo, ')
          ..write('questionType: $questionType, ')
          ..write('questionName: $questionName, ')
          ..write('questionDesc: $questionDesc, ')
          ..write('questionImg: $questionImg, ')
          ..write('correctValue: $correctValue, ')
          ..write('starsGrade: $starsGrade, ')
          ..write('isDoneFlag: $isDoneFlag, ')
          ..write('isOpenFlag: $isOpenFlag, ')
          ..write('quizNo: $quizNo')
          ..write(')'))
        .toString();
  }
}

class $QuestionOptionsTable extends QuestionOptions
    with TableInfo<$QuestionOptionsTable, QuestionOptionsEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $QuestionOptionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _optionNoMeta =
      const VerificationMeta('optionNo');
  @override
  late final GeneratedColumn<int> optionNo = GeneratedColumn<int>(
      'option_no', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _optionTypeMeta =
      const VerificationMeta('optionType');
  @override
  late final GeneratedColumn<int> optionType = GeneratedColumn<int>(
      'option_type', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _optionDescMeta =
      const VerificationMeta('optionDesc');
  @override
  late final GeneratedColumn<String> optionDesc = GeneratedColumn<String>(
      'option_desc', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _optionImgMeta =
      const VerificationMeta('optionImg');
  @override
  late final GeneratedColumn<String> optionImg = GeneratedColumn<String>(
      'option_img', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _optionValueMeta =
      const VerificationMeta('optionValue');
  @override
  late final GeneratedColumn<String> optionValue = GeneratedColumn<String>(
      'option_value', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _questionNoMeta =
      const VerificationMeta('questionNo');
  @override
  late final GeneratedColumn<int> questionNo = GeneratedColumn<int>(
      'question_no', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        optionNo,
        optionType,
        optionDesc,
        optionImg,
        optionValue,
        questionNo
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'question_options';
  @override
  VerificationContext validateIntegrity(
      Insertable<QuestionOptionsEntity> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('option_no')) {
      context.handle(_optionNoMeta,
          optionNo.isAcceptableOrUnknown(data['option_no']!, _optionNoMeta));
    } else if (isInserting) {
      context.missing(_optionNoMeta);
    }
    if (data.containsKey('option_type')) {
      context.handle(
          _optionTypeMeta,
          optionType.isAcceptableOrUnknown(
              data['option_type']!, _optionTypeMeta));
    } else if (isInserting) {
      context.missing(_optionTypeMeta);
    }
    if (data.containsKey('option_desc')) {
      context.handle(
          _optionDescMeta,
          optionDesc.isAcceptableOrUnknown(
              data['option_desc']!, _optionDescMeta));
    } else if (isInserting) {
      context.missing(_optionDescMeta);
    }
    if (data.containsKey('option_img')) {
      context.handle(_optionImgMeta,
          optionImg.isAcceptableOrUnknown(data['option_img']!, _optionImgMeta));
    } else if (isInserting) {
      context.missing(_optionImgMeta);
    }
    if (data.containsKey('option_value')) {
      context.handle(
          _optionValueMeta,
          optionValue.isAcceptableOrUnknown(
              data['option_value']!, _optionValueMeta));
    } else if (isInserting) {
      context.missing(_optionValueMeta);
    }
    if (data.containsKey('question_no')) {
      context.handle(
          _questionNoMeta,
          questionNo.isAcceptableOrUnknown(
              data['question_no']!, _questionNoMeta));
    } else if (isInserting) {
      context.missing(_questionNoMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  QuestionOptionsEntity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return QuestionOptionsEntity(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      optionNo: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}option_no'])!,
      optionType: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}option_type'])!,
      optionValue: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}option_value'])!,
      optionImg: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}option_img'])!,
      optionDesc: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}option_desc'])!,
      questionNo: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}question_no'])!,
    );
  }

  @override
  $QuestionOptionsTable createAlias(String alias) {
    return $QuestionOptionsTable(attachedDatabase, alias);
  }
}

class QuestionOptionsCompanion extends UpdateCompanion<QuestionOptionsEntity> {
  final Value<int> id;
  final Value<int> optionNo;
  final Value<int> optionType;
  final Value<String> optionDesc;
  final Value<String> optionImg;
  final Value<String> optionValue;
  final Value<int> questionNo;
  const QuestionOptionsCompanion({
    this.id = const Value.absent(),
    this.optionNo = const Value.absent(),
    this.optionType = const Value.absent(),
    this.optionDesc = const Value.absent(),
    this.optionImg = const Value.absent(),
    this.optionValue = const Value.absent(),
    this.questionNo = const Value.absent(),
  });
  QuestionOptionsCompanion.insert({
    this.id = const Value.absent(),
    required int optionNo,
    required int optionType,
    required String optionDesc,
    required String optionImg,
    required String optionValue,
    required int questionNo,
  })  : optionNo = Value(optionNo),
        optionType = Value(optionType),
        optionDesc = Value(optionDesc),
        optionImg = Value(optionImg),
        optionValue = Value(optionValue),
        questionNo = Value(questionNo);
  static Insertable<QuestionOptionsEntity> custom({
    Expression<int>? id,
    Expression<int>? optionNo,
    Expression<int>? optionType,
    Expression<String>? optionDesc,
    Expression<String>? optionImg,
    Expression<String>? optionValue,
    Expression<int>? questionNo,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (optionNo != null) 'option_no': optionNo,
      if (optionType != null) 'option_type': optionType,
      if (optionDesc != null) 'option_desc': optionDesc,
      if (optionImg != null) 'option_img': optionImg,
      if (optionValue != null) 'option_value': optionValue,
      if (questionNo != null) 'question_no': questionNo,
    });
  }

  QuestionOptionsCompanion copyWith(
      {Value<int>? id,
      Value<int>? optionNo,
      Value<int>? optionType,
      Value<String>? optionDesc,
      Value<String>? optionImg,
      Value<String>? optionValue,
      Value<int>? questionNo}) {
    return QuestionOptionsCompanion(
      id: id ?? this.id,
      optionNo: optionNo ?? this.optionNo,
      optionType: optionType ?? this.optionType,
      optionDesc: optionDesc ?? this.optionDesc,
      optionImg: optionImg ?? this.optionImg,
      optionValue: optionValue ?? this.optionValue,
      questionNo: questionNo ?? this.questionNo,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (optionNo.present) {
      map['option_no'] = Variable<int>(optionNo.value);
    }
    if (optionType.present) {
      map['option_type'] = Variable<int>(optionType.value);
    }
    if (optionDesc.present) {
      map['option_desc'] = Variable<String>(optionDesc.value);
    }
    if (optionImg.present) {
      map['option_img'] = Variable<String>(optionImg.value);
    }
    if (optionValue.present) {
      map['option_value'] = Variable<String>(optionValue.value);
    }
    if (questionNo.present) {
      map['question_no'] = Variable<int>(questionNo.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('QuestionOptionsCompanion(')
          ..write('id: $id, ')
          ..write('optionNo: $optionNo, ')
          ..write('optionType: $optionType, ')
          ..write('optionDesc: $optionDesc, ')
          ..write('optionImg: $optionImg, ')
          ..write('optionValue: $optionValue, ')
          ..write('questionNo: $questionNo')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $CategoriesTable categories = $CategoriesTable(this);
  late final $TodoEntriesTable todoEntries = $TodoEntriesTable(this);
  late final $PlaylistTable playlist = $PlaylistTable(this);
  late final $LevelTable level = $LevelTable(this);
  late final $StageTable stage = $StageTable(this);
  late final $LearningTable learning = $LearningTable(this);
  late final $QuizTable quiz = $QuizTable(this);
  late final $QuestionTable question = $QuestionTable(this);
  late final $QuestionOptionsTable questionOptions =
      $QuestionOptionsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
        categories,
        todoEntries,
        playlist,
        level,
        stage,
        learning,
        quiz,
        question,
        questionOptions
      ];
}

typedef $$CategoriesTableCreateCompanionBuilder = CategoriesCompanion Function({
  Value<int> id,
  required String name,
  required Color color,
});
typedef $$CategoriesTableUpdateCompanionBuilder = CategoriesCompanion Function({
  Value<int> id,
  Value<String> name,
  Value<Color> color,
});

class $$CategoriesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $CategoriesTable,
    Category,
    $$CategoriesTableFilterComposer,
    $$CategoriesTableOrderingComposer,
    $$CategoriesTableCreateCompanionBuilder,
    $$CategoriesTableUpdateCompanionBuilder> {
  $$CategoriesTableTableManager(_$AppDatabase db, $CategoriesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          filteringComposer:
              $$CategoriesTableFilterComposer(ComposerState(db, table)),
          orderingComposer:
              $$CategoriesTableOrderingComposer(ComposerState(db, table)),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<Color> color = const Value.absent(),
          }) =>
              CategoriesCompanion(
            id: id,
            name: name,
            color: color,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String name,
            required Color color,
          }) =>
              CategoriesCompanion.insert(
            id: id,
            name: name,
            color: color,
          ),
        ));
}

class $$CategoriesTableFilterComposer
    extends FilterComposer<_$AppDatabase, $CategoriesTable> {
  $$CategoriesTableFilterComposer(super.$state);
  ColumnFilters<int> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get name => $state.composableBuilder(
      column: $state.table.name,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnWithTypeConverterFilters<Color, Color, int> get color =>
      $state.composableBuilder(
          column: $state.table.color,
          builder: (column, joinBuilders) => ColumnWithTypeConverterFilters(
              column,
              joinBuilders: joinBuilders));

  ComposableFilter todoEntriesRefs(
      ComposableFilter Function($$TodoEntriesTableFilterComposer f) f) {
    final $$TodoEntriesTableFilterComposer composer = $state.composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $state.db.todoEntries,
        getReferencedColumn: (t) => t.category,
        builder: (joinBuilder, parentComposers) =>
            $$TodoEntriesTableFilterComposer(ComposerState($state.db,
                $state.db.todoEntries, joinBuilder, parentComposers)));
    return f(composer);
  }
}

class $$CategoriesTableOrderingComposer
    extends OrderingComposer<_$AppDatabase, $CategoriesTable> {
  $$CategoriesTableOrderingComposer(super.$state);
  ColumnOrderings<int> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get name => $state.composableBuilder(
      column: $state.table.name,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get color => $state.composableBuilder(
      column: $state.table.color,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));
}

typedef $$TodoEntriesTableCreateCompanionBuilder = TodoEntriesCompanion
    Function({
  Value<int> id,
  required String description,
  Value<int?> category,
  Value<DateTime?> dueDate,
});
typedef $$TodoEntriesTableUpdateCompanionBuilder = TodoEntriesCompanion
    Function({
  Value<int> id,
  Value<String> description,
  Value<int?> category,
  Value<DateTime?> dueDate,
});

class $$TodoEntriesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $TodoEntriesTable,
    TodoEntry,
    $$TodoEntriesTableFilterComposer,
    $$TodoEntriesTableOrderingComposer,
    $$TodoEntriesTableCreateCompanionBuilder,
    $$TodoEntriesTableUpdateCompanionBuilder> {
  $$TodoEntriesTableTableManager(_$AppDatabase db, $TodoEntriesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          filteringComposer:
              $$TodoEntriesTableFilterComposer(ComposerState(db, table)),
          orderingComposer:
              $$TodoEntriesTableOrderingComposer(ComposerState(db, table)),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> description = const Value.absent(),
            Value<int?> category = const Value.absent(),
            Value<DateTime?> dueDate = const Value.absent(),
          }) =>
              TodoEntriesCompanion(
            id: id,
            description: description,
            category: category,
            dueDate: dueDate,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String description,
            Value<int?> category = const Value.absent(),
            Value<DateTime?> dueDate = const Value.absent(),
          }) =>
              TodoEntriesCompanion.insert(
            id: id,
            description: description,
            category: category,
            dueDate: dueDate,
          ),
        ));
}

class $$TodoEntriesTableFilterComposer
    extends FilterComposer<_$AppDatabase, $TodoEntriesTable> {
  $$TodoEntriesTableFilterComposer(super.$state);
  ColumnFilters<int> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get description => $state.composableBuilder(
      column: $state.table.description,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<DateTime> get dueDate => $state.composableBuilder(
      column: $state.table.dueDate,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  $$CategoriesTableFilterComposer get category {
    final $$CategoriesTableFilterComposer composer = $state.composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.category,
        referencedTable: $state.db.categories,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder, parentComposers) =>
            $$CategoriesTableFilterComposer(ComposerState($state.db,
                $state.db.categories, joinBuilder, parentComposers)));
    return composer;
  }
}

class $$TodoEntriesTableOrderingComposer
    extends OrderingComposer<_$AppDatabase, $TodoEntriesTable> {
  $$TodoEntriesTableOrderingComposer(super.$state);
  ColumnOrderings<int> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get description => $state.composableBuilder(
      column: $state.table.description,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<DateTime> get dueDate => $state.composableBuilder(
      column: $state.table.dueDate,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  $$CategoriesTableOrderingComposer get category {
    final $$CategoriesTableOrderingComposer composer = $state.composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.category,
        referencedTable: $state.db.categories,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder, parentComposers) =>
            $$CategoriesTableOrderingComposer(ComposerState($state.db,
                $state.db.categories, joinBuilder, parentComposers)));
    return composer;
  }
}

typedef $$PlaylistTableCreateCompanionBuilder = PlaylistCompanion Function({
  Value<int> id,
  required String name,
  required int numberOfSongs,
  required int userId,
});
typedef $$PlaylistTableUpdateCompanionBuilder = PlaylistCompanion Function({
  Value<int> id,
  Value<String> name,
  Value<int> numberOfSongs,
  Value<int> userId,
});

class $$PlaylistTableTableManager extends RootTableManager<
    _$AppDatabase,
    $PlaylistTable,
    PlaylistEntity,
    $$PlaylistTableFilterComposer,
    $$PlaylistTableOrderingComposer,
    $$PlaylistTableCreateCompanionBuilder,
    $$PlaylistTableUpdateCompanionBuilder> {
  $$PlaylistTableTableManager(_$AppDatabase db, $PlaylistTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          filteringComposer:
              $$PlaylistTableFilterComposer(ComposerState(db, table)),
          orderingComposer:
              $$PlaylistTableOrderingComposer(ComposerState(db, table)),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<int> numberOfSongs = const Value.absent(),
            Value<int> userId = const Value.absent(),
          }) =>
              PlaylistCompanion(
            id: id,
            name: name,
            numberOfSongs: numberOfSongs,
            userId: userId,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String name,
            required int numberOfSongs,
            required int userId,
          }) =>
              PlaylistCompanion.insert(
            id: id,
            name: name,
            numberOfSongs: numberOfSongs,
            userId: userId,
          ),
        ));
}

class $$PlaylistTableFilterComposer
    extends FilterComposer<_$AppDatabase, $PlaylistTable> {
  $$PlaylistTableFilterComposer(super.$state);
  ColumnFilters<int> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get name => $state.composableBuilder(
      column: $state.table.name,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get numberOfSongs => $state.composableBuilder(
      column: $state.table.numberOfSongs,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get userId => $state.composableBuilder(
      column: $state.table.userId,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));
}

class $$PlaylistTableOrderingComposer
    extends OrderingComposer<_$AppDatabase, $PlaylistTable> {
  $$PlaylistTableOrderingComposer(super.$state);
  ColumnOrderings<int> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get name => $state.composableBuilder(
      column: $state.table.name,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get numberOfSongs => $state.composableBuilder(
      column: $state.table.numberOfSongs,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get userId => $state.composableBuilder(
      column: $state.table.userId,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));
}

typedef $$LevelTableCreateCompanionBuilder = LevelCompanion Function({
  Value<int> id,
  required String levelName,
  required String levelImg,
  required int levelNo,
  required int isCurrentFlag,
  required int isOpenFlag,
});
typedef $$LevelTableUpdateCompanionBuilder = LevelCompanion Function({
  Value<int> id,
  Value<String> levelName,
  Value<String> levelImg,
  Value<int> levelNo,
  Value<int> isCurrentFlag,
  Value<int> isOpenFlag,
});

class $$LevelTableTableManager extends RootTableManager<
    _$AppDatabase,
    $LevelTable,
    LevelEntity,
    $$LevelTableFilterComposer,
    $$LevelTableOrderingComposer,
    $$LevelTableCreateCompanionBuilder,
    $$LevelTableUpdateCompanionBuilder> {
  $$LevelTableTableManager(_$AppDatabase db, $LevelTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          filteringComposer:
              $$LevelTableFilterComposer(ComposerState(db, table)),
          orderingComposer:
              $$LevelTableOrderingComposer(ComposerState(db, table)),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> levelName = const Value.absent(),
            Value<String> levelImg = const Value.absent(),
            Value<int> levelNo = const Value.absent(),
            Value<int> isCurrentFlag = const Value.absent(),
            Value<int> isOpenFlag = const Value.absent(),
          }) =>
              LevelCompanion(
            id: id,
            levelName: levelName,
            levelImg: levelImg,
            levelNo: levelNo,
            isCurrentFlag: isCurrentFlag,
            isOpenFlag: isOpenFlag,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String levelName,
            required String levelImg,
            required int levelNo,
            required int isCurrentFlag,
            required int isOpenFlag,
          }) =>
              LevelCompanion.insert(
            id: id,
            levelName: levelName,
            levelImg: levelImg,
            levelNo: levelNo,
            isCurrentFlag: isCurrentFlag,
            isOpenFlag: isOpenFlag,
          ),
        ));
}

class $$LevelTableFilterComposer
    extends FilterComposer<_$AppDatabase, $LevelTable> {
  $$LevelTableFilterComposer(super.$state);
  ColumnFilters<int> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get levelName => $state.composableBuilder(
      column: $state.table.levelName,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get levelImg => $state.composableBuilder(
      column: $state.table.levelImg,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get levelNo => $state.composableBuilder(
      column: $state.table.levelNo,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get isCurrentFlag => $state.composableBuilder(
      column: $state.table.isCurrentFlag,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get isOpenFlag => $state.composableBuilder(
      column: $state.table.isOpenFlag,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));
}

class $$LevelTableOrderingComposer
    extends OrderingComposer<_$AppDatabase, $LevelTable> {
  $$LevelTableOrderingComposer(super.$state);
  ColumnOrderings<int> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get levelName => $state.composableBuilder(
      column: $state.table.levelName,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get levelImg => $state.composableBuilder(
      column: $state.table.levelImg,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get levelNo => $state.composableBuilder(
      column: $state.table.levelNo,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get isCurrentFlag => $state.composableBuilder(
      column: $state.table.isCurrentFlag,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get isOpenFlag => $state.composableBuilder(
      column: $state.table.isOpenFlag,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));
}

typedef $$StageTableCreateCompanionBuilder = StageCompanion Function({
  Value<int> id,
  required String stageName,
  required String stageDesc,
  required String stageImg,
  required int stageNo,
  required int stageType,
  required double starsGrade,
  required int isDoneFlag,
  required int isOpenFlag,
  required int levelId,
  required bool isLastStage,
});
typedef $$StageTableUpdateCompanionBuilder = StageCompanion Function({
  Value<int> id,
  Value<String> stageName,
  Value<String> stageDesc,
  Value<String> stageImg,
  Value<int> stageNo,
  Value<int> stageType,
  Value<double> starsGrade,
  Value<int> isDoneFlag,
  Value<int> isOpenFlag,
  Value<int> levelId,
  Value<bool> isLastStage,
});

class $$StageTableTableManager extends RootTableManager<
    _$AppDatabase,
    $StageTable,
    StageEntity,
    $$StageTableFilterComposer,
    $$StageTableOrderingComposer,
    $$StageTableCreateCompanionBuilder,
    $$StageTableUpdateCompanionBuilder> {
  $$StageTableTableManager(_$AppDatabase db, $StageTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          filteringComposer:
              $$StageTableFilterComposer(ComposerState(db, table)),
          orderingComposer:
              $$StageTableOrderingComposer(ComposerState(db, table)),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> stageName = const Value.absent(),
            Value<String> stageDesc = const Value.absent(),
            Value<String> stageImg = const Value.absent(),
            Value<int> stageNo = const Value.absent(),
            Value<int> stageType = const Value.absent(),
            Value<double> starsGrade = const Value.absent(),
            Value<int> isDoneFlag = const Value.absent(),
            Value<int> isOpenFlag = const Value.absent(),
            Value<int> levelId = const Value.absent(),
            Value<bool> isLastStage = const Value.absent(),
          }) =>
              StageCompanion(
            id: id,
            stageName: stageName,
            stageDesc: stageDesc,
            stageImg: stageImg,
            stageNo: stageNo,
            stageType: stageType,
            starsGrade: starsGrade,
            isDoneFlag: isDoneFlag,
            isOpenFlag: isOpenFlag,
            levelId: levelId,
            isLastStage: isLastStage,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String stageName,
            required String stageDesc,
            required String stageImg,
            required int stageNo,
            required int stageType,
            required double starsGrade,
            required int isDoneFlag,
            required int isOpenFlag,
            required int levelId,
            required bool isLastStage,
          }) =>
              StageCompanion.insert(
            id: id,
            stageName: stageName,
            stageDesc: stageDesc,
            stageImg: stageImg,
            stageNo: stageNo,
            stageType: stageType,
            starsGrade: starsGrade,
            isDoneFlag: isDoneFlag,
            isOpenFlag: isOpenFlag,
            levelId: levelId,
            isLastStage: isLastStage,
          ),
        ));
}

class $$StageTableFilterComposer
    extends FilterComposer<_$AppDatabase, $StageTable> {
  $$StageTableFilterComposer(super.$state);
  ColumnFilters<int> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get stageName => $state.composableBuilder(
      column: $state.table.stageName,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get stageDesc => $state.composableBuilder(
      column: $state.table.stageDesc,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get stageImg => $state.composableBuilder(
      column: $state.table.stageImg,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get stageNo => $state.composableBuilder(
      column: $state.table.stageNo,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get stageType => $state.composableBuilder(
      column: $state.table.stageType,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<double> get starsGrade => $state.composableBuilder(
      column: $state.table.starsGrade,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get isDoneFlag => $state.composableBuilder(
      column: $state.table.isDoneFlag,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get isOpenFlag => $state.composableBuilder(
      column: $state.table.isOpenFlag,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get levelId => $state.composableBuilder(
      column: $state.table.levelId,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<bool> get isLastStage => $state.composableBuilder(
      column: $state.table.isLastStage,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));
}

class $$StageTableOrderingComposer
    extends OrderingComposer<_$AppDatabase, $StageTable> {
  $$StageTableOrderingComposer(super.$state);
  ColumnOrderings<int> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get stageName => $state.composableBuilder(
      column: $state.table.stageName,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get stageDesc => $state.composableBuilder(
      column: $state.table.stageDesc,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get stageImg => $state.composableBuilder(
      column: $state.table.stageImg,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get stageNo => $state.composableBuilder(
      column: $state.table.stageNo,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get stageType => $state.composableBuilder(
      column: $state.table.stageType,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<double> get starsGrade => $state.composableBuilder(
      column: $state.table.starsGrade,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get isDoneFlag => $state.composableBuilder(
      column: $state.table.isDoneFlag,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get isOpenFlag => $state.composableBuilder(
      column: $state.table.isOpenFlag,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get levelId => $state.composableBuilder(
      column: $state.table.levelId,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<bool> get isLastStage => $state.composableBuilder(
      column: $state.table.isLastStage,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));
}

typedef $$LearningTableCreateCompanionBuilder = LearningCompanion Function({
  Value<int> id,
  required int learningNo,
  required String learningName,
  required String learningDesc,
  required String learningValue,
  required String signLangImg,
  required String learningImg,
  required double starsGrade,
  required int stageNo,
});
typedef $$LearningTableUpdateCompanionBuilder = LearningCompanion Function({
  Value<int> id,
  Value<int> learningNo,
  Value<String> learningName,
  Value<String> learningDesc,
  Value<String> learningValue,
  Value<String> signLangImg,
  Value<String> learningImg,
  Value<double> starsGrade,
  Value<int> stageNo,
});

class $$LearningTableTableManager extends RootTableManager<
    _$AppDatabase,
    $LearningTable,
    LearningEntity,
    $$LearningTableFilterComposer,
    $$LearningTableOrderingComposer,
    $$LearningTableCreateCompanionBuilder,
    $$LearningTableUpdateCompanionBuilder> {
  $$LearningTableTableManager(_$AppDatabase db, $LearningTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          filteringComposer:
              $$LearningTableFilterComposer(ComposerState(db, table)),
          orderingComposer:
              $$LearningTableOrderingComposer(ComposerState(db, table)),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> learningNo = const Value.absent(),
            Value<String> learningName = const Value.absent(),
            Value<String> learningDesc = const Value.absent(),
            Value<String> learningValue = const Value.absent(),
            Value<String> signLangImg = const Value.absent(),
            Value<String> learningImg = const Value.absent(),
            Value<double> starsGrade = const Value.absent(),
            Value<int> stageNo = const Value.absent(),
          }) =>
              LearningCompanion(
            id: id,
            learningNo: learningNo,
            learningName: learningName,
            learningDesc: learningDesc,
            learningValue: learningValue,
            signLangImg: signLangImg,
            learningImg: learningImg,
            starsGrade: starsGrade,
            stageNo: stageNo,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int learningNo,
            required String learningName,
            required String learningDesc,
            required String learningValue,
            required String signLangImg,
            required String learningImg,
            required double starsGrade,
            required int stageNo,
          }) =>
              LearningCompanion.insert(
            id: id,
            learningNo: learningNo,
            learningName: learningName,
            learningDesc: learningDesc,
            learningValue: learningValue,
            signLangImg: signLangImg,
            learningImg: learningImg,
            starsGrade: starsGrade,
            stageNo: stageNo,
          ),
        ));
}

class $$LearningTableFilterComposer
    extends FilterComposer<_$AppDatabase, $LearningTable> {
  $$LearningTableFilterComposer(super.$state);
  ColumnFilters<int> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get learningNo => $state.composableBuilder(
      column: $state.table.learningNo,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get learningName => $state.composableBuilder(
      column: $state.table.learningName,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get learningDesc => $state.composableBuilder(
      column: $state.table.learningDesc,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get learningValue => $state.composableBuilder(
      column: $state.table.learningValue,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get signLangImg => $state.composableBuilder(
      column: $state.table.signLangImg,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get learningImg => $state.composableBuilder(
      column: $state.table.learningImg,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<double> get starsGrade => $state.composableBuilder(
      column: $state.table.starsGrade,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get stageNo => $state.composableBuilder(
      column: $state.table.stageNo,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));
}

class $$LearningTableOrderingComposer
    extends OrderingComposer<_$AppDatabase, $LearningTable> {
  $$LearningTableOrderingComposer(super.$state);
  ColumnOrderings<int> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get learningNo => $state.composableBuilder(
      column: $state.table.learningNo,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get learningName => $state.composableBuilder(
      column: $state.table.learningName,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get learningDesc => $state.composableBuilder(
      column: $state.table.learningDesc,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get learningValue => $state.composableBuilder(
      column: $state.table.learningValue,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get signLangImg => $state.composableBuilder(
      column: $state.table.signLangImg,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get learningImg => $state.composableBuilder(
      column: $state.table.learningImg,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<double> get starsGrade => $state.composableBuilder(
      column: $state.table.starsGrade,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get stageNo => $state.composableBuilder(
      column: $state.table.stageNo,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));
}

typedef $$QuizTableCreateCompanionBuilder = QuizCompanion Function({
  Value<int> id,
  required int quizNo,
  required int questionsCount,
  required String quizName,
  required String quizImg,
  required double starsGrade,
  required int stageNo,
});
typedef $$QuizTableUpdateCompanionBuilder = QuizCompanion Function({
  Value<int> id,
  Value<int> quizNo,
  Value<int> questionsCount,
  Value<String> quizName,
  Value<String> quizImg,
  Value<double> starsGrade,
  Value<int> stageNo,
});

class $$QuizTableTableManager extends RootTableManager<
    _$AppDatabase,
    $QuizTable,
    QuizEntity,
    $$QuizTableFilterComposer,
    $$QuizTableOrderingComposer,
    $$QuizTableCreateCompanionBuilder,
    $$QuizTableUpdateCompanionBuilder> {
  $$QuizTableTableManager(_$AppDatabase db, $QuizTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          filteringComposer:
              $$QuizTableFilterComposer(ComposerState(db, table)),
          orderingComposer:
              $$QuizTableOrderingComposer(ComposerState(db, table)),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> quizNo = const Value.absent(),
            Value<int> questionsCount = const Value.absent(),
            Value<String> quizName = const Value.absent(),
            Value<String> quizImg = const Value.absent(),
            Value<double> starsGrade = const Value.absent(),
            Value<int> stageNo = const Value.absent(),
          }) =>
              QuizCompanion(
            id: id,
            quizNo: quizNo,
            questionsCount: questionsCount,
            quizName: quizName,
            quizImg: quizImg,
            starsGrade: starsGrade,
            stageNo: stageNo,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int quizNo,
            required int questionsCount,
            required String quizName,
            required String quizImg,
            required double starsGrade,
            required int stageNo,
          }) =>
              QuizCompanion.insert(
            id: id,
            quizNo: quizNo,
            questionsCount: questionsCount,
            quizName: quizName,
            quizImg: quizImg,
            starsGrade: starsGrade,
            stageNo: stageNo,
          ),
        ));
}

class $$QuizTableFilterComposer
    extends FilterComposer<_$AppDatabase, $QuizTable> {
  $$QuizTableFilterComposer(super.$state);
  ColumnFilters<int> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get quizNo => $state.composableBuilder(
      column: $state.table.quizNo,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get questionsCount => $state.composableBuilder(
      column: $state.table.questionsCount,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get quizName => $state.composableBuilder(
      column: $state.table.quizName,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get quizImg => $state.composableBuilder(
      column: $state.table.quizImg,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<double> get starsGrade => $state.composableBuilder(
      column: $state.table.starsGrade,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get stageNo => $state.composableBuilder(
      column: $state.table.stageNo,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));
}

class $$QuizTableOrderingComposer
    extends OrderingComposer<_$AppDatabase, $QuizTable> {
  $$QuizTableOrderingComposer(super.$state);
  ColumnOrderings<int> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get quizNo => $state.composableBuilder(
      column: $state.table.quizNo,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get questionsCount => $state.composableBuilder(
      column: $state.table.questionsCount,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get quizName => $state.composableBuilder(
      column: $state.table.quizName,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get quizImg => $state.composableBuilder(
      column: $state.table.quizImg,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<double> get starsGrade => $state.composableBuilder(
      column: $state.table.starsGrade,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get stageNo => $state.composableBuilder(
      column: $state.table.stageNo,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));
}

typedef $$QuestionTableCreateCompanionBuilder = QuestionCompanion Function({
  Value<int> id,
  required int questionNo,
  required int questionType,
  required String questionName,
  required String questionDesc,
  required String questionImg,
  required String correctValue,
  required double starsGrade,
  required int isDoneFlag,
  required int isOpenFlag,
  required int quizNo,
});
typedef $$QuestionTableUpdateCompanionBuilder = QuestionCompanion Function({
  Value<int> id,
  Value<int> questionNo,
  Value<int> questionType,
  Value<String> questionName,
  Value<String> questionDesc,
  Value<String> questionImg,
  Value<String> correctValue,
  Value<double> starsGrade,
  Value<int> isDoneFlag,
  Value<int> isOpenFlag,
  Value<int> quizNo,
});

class $$QuestionTableTableManager extends RootTableManager<
    _$AppDatabase,
    $QuestionTable,
    QuestionEntity,
    $$QuestionTableFilterComposer,
    $$QuestionTableOrderingComposer,
    $$QuestionTableCreateCompanionBuilder,
    $$QuestionTableUpdateCompanionBuilder> {
  $$QuestionTableTableManager(_$AppDatabase db, $QuestionTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          filteringComposer:
              $$QuestionTableFilterComposer(ComposerState(db, table)),
          orderingComposer:
              $$QuestionTableOrderingComposer(ComposerState(db, table)),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> questionNo = const Value.absent(),
            Value<int> questionType = const Value.absent(),
            Value<String> questionName = const Value.absent(),
            Value<String> questionDesc = const Value.absent(),
            Value<String> questionImg = const Value.absent(),
            Value<String> correctValue = const Value.absent(),
            Value<double> starsGrade = const Value.absent(),
            Value<int> isDoneFlag = const Value.absent(),
            Value<int> isOpenFlag = const Value.absent(),
            Value<int> quizNo = const Value.absent(),
          }) =>
              QuestionCompanion(
            id: id,
            questionNo: questionNo,
            questionType: questionType,
            questionName: questionName,
            questionDesc: questionDesc,
            questionImg: questionImg,
            correctValue: correctValue,
            starsGrade: starsGrade,
            isDoneFlag: isDoneFlag,
            isOpenFlag: isOpenFlag,
            quizNo: quizNo,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int questionNo,
            required int questionType,
            required String questionName,
            required String questionDesc,
            required String questionImg,
            required String correctValue,
            required double starsGrade,
            required int isDoneFlag,
            required int isOpenFlag,
            required int quizNo,
          }) =>
              QuestionCompanion.insert(
            id: id,
            questionNo: questionNo,
            questionType: questionType,
            questionName: questionName,
            questionDesc: questionDesc,
            questionImg: questionImg,
            correctValue: correctValue,
            starsGrade: starsGrade,
            isDoneFlag: isDoneFlag,
            isOpenFlag: isOpenFlag,
            quizNo: quizNo,
          ),
        ));
}

class $$QuestionTableFilterComposer
    extends FilterComposer<_$AppDatabase, $QuestionTable> {
  $$QuestionTableFilterComposer(super.$state);
  ColumnFilters<int> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get questionNo => $state.composableBuilder(
      column: $state.table.questionNo,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get questionType => $state.composableBuilder(
      column: $state.table.questionType,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get questionName => $state.composableBuilder(
      column: $state.table.questionName,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get questionDesc => $state.composableBuilder(
      column: $state.table.questionDesc,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get questionImg => $state.composableBuilder(
      column: $state.table.questionImg,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get correctValue => $state.composableBuilder(
      column: $state.table.correctValue,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<double> get starsGrade => $state.composableBuilder(
      column: $state.table.starsGrade,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get isDoneFlag => $state.composableBuilder(
      column: $state.table.isDoneFlag,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get isOpenFlag => $state.composableBuilder(
      column: $state.table.isOpenFlag,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get quizNo => $state.composableBuilder(
      column: $state.table.quizNo,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));
}

class $$QuestionTableOrderingComposer
    extends OrderingComposer<_$AppDatabase, $QuestionTable> {
  $$QuestionTableOrderingComposer(super.$state);
  ColumnOrderings<int> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get questionNo => $state.composableBuilder(
      column: $state.table.questionNo,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get questionType => $state.composableBuilder(
      column: $state.table.questionType,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get questionName => $state.composableBuilder(
      column: $state.table.questionName,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get questionDesc => $state.composableBuilder(
      column: $state.table.questionDesc,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get questionImg => $state.composableBuilder(
      column: $state.table.questionImg,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get correctValue => $state.composableBuilder(
      column: $state.table.correctValue,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<double> get starsGrade => $state.composableBuilder(
      column: $state.table.starsGrade,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get isDoneFlag => $state.composableBuilder(
      column: $state.table.isDoneFlag,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get isOpenFlag => $state.composableBuilder(
      column: $state.table.isOpenFlag,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get quizNo => $state.composableBuilder(
      column: $state.table.quizNo,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));
}

typedef $$QuestionOptionsTableCreateCompanionBuilder = QuestionOptionsCompanion
    Function({
  Value<int> id,
  required int optionNo,
  required int optionType,
  required String optionDesc,
  required String optionImg,
  required String optionValue,
  required int questionNo,
});
typedef $$QuestionOptionsTableUpdateCompanionBuilder = QuestionOptionsCompanion
    Function({
  Value<int> id,
  Value<int> optionNo,
  Value<int> optionType,
  Value<String> optionDesc,
  Value<String> optionImg,
  Value<String> optionValue,
  Value<int> questionNo,
});

class $$QuestionOptionsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $QuestionOptionsTable,
    QuestionOptionsEntity,
    $$QuestionOptionsTableFilterComposer,
    $$QuestionOptionsTableOrderingComposer,
    $$QuestionOptionsTableCreateCompanionBuilder,
    $$QuestionOptionsTableUpdateCompanionBuilder> {
  $$QuestionOptionsTableTableManager(
      _$AppDatabase db, $QuestionOptionsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          filteringComposer:
              $$QuestionOptionsTableFilterComposer(ComposerState(db, table)),
          orderingComposer:
              $$QuestionOptionsTableOrderingComposer(ComposerState(db, table)),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> optionNo = const Value.absent(),
            Value<int> optionType = const Value.absent(),
            Value<String> optionDesc = const Value.absent(),
            Value<String> optionImg = const Value.absent(),
            Value<String> optionValue = const Value.absent(),
            Value<int> questionNo = const Value.absent(),
          }) =>
              QuestionOptionsCompanion(
            id: id,
            optionNo: optionNo,
            optionType: optionType,
            optionDesc: optionDesc,
            optionImg: optionImg,
            optionValue: optionValue,
            questionNo: questionNo,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int optionNo,
            required int optionType,
            required String optionDesc,
            required String optionImg,
            required String optionValue,
            required int questionNo,
          }) =>
              QuestionOptionsCompanion.insert(
            id: id,
            optionNo: optionNo,
            optionType: optionType,
            optionDesc: optionDesc,
            optionImg: optionImg,
            optionValue: optionValue,
            questionNo: questionNo,
          ),
        ));
}

class $$QuestionOptionsTableFilterComposer
    extends FilterComposer<_$AppDatabase, $QuestionOptionsTable> {
  $$QuestionOptionsTableFilterComposer(super.$state);
  ColumnFilters<int> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get optionNo => $state.composableBuilder(
      column: $state.table.optionNo,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get optionType => $state.composableBuilder(
      column: $state.table.optionType,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get optionDesc => $state.composableBuilder(
      column: $state.table.optionDesc,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get optionImg => $state.composableBuilder(
      column: $state.table.optionImg,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get optionValue => $state.composableBuilder(
      column: $state.table.optionValue,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get questionNo => $state.composableBuilder(
      column: $state.table.questionNo,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));
}

class $$QuestionOptionsTableOrderingComposer
    extends OrderingComposer<_$AppDatabase, $QuestionOptionsTable> {
  $$QuestionOptionsTableOrderingComposer(super.$state);
  ColumnOrderings<int> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get optionNo => $state.composableBuilder(
      column: $state.table.optionNo,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get optionType => $state.composableBuilder(
      column: $state.table.optionType,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get optionDesc => $state.composableBuilder(
      column: $state.table.optionDesc,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get optionImg => $state.composableBuilder(
      column: $state.table.optionImg,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get optionValue => $state.composableBuilder(
      column: $state.table.optionValue,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get questionNo => $state.composableBuilder(
      column: $state.table.questionNo,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));
}

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$CategoriesTableTableManager get categories =>
      $$CategoriesTableTableManager(_db, _db.categories);
  $$TodoEntriesTableTableManager get todoEntries =>
      $$TodoEntriesTableTableManager(_db, _db.todoEntries);
  $$PlaylistTableTableManager get playlist =>
      $$PlaylistTableTableManager(_db, _db.playlist);
  $$LevelTableTableManager get level =>
      $$LevelTableTableManager(_db, _db.level);
  $$StageTableTableManager get stage =>
      $$StageTableTableManager(_db, _db.stage);
  $$LearningTableTableManager get learning =>
      $$LearningTableTableManager(_db, _db.learning);
  $$QuizTableTableManager get quiz => $$QuizTableTableManager(_db, _db.quiz);
  $$QuestionTableTableManager get question =>
      $$QuestionTableTableManager(_db, _db.question);
  $$QuestionOptionsTableTableManager get questionOptions =>
      $$QuestionOptionsTableTableManager(_db, _db.questionOptions);
}
