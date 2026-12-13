// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $GamesTable extends Games with TableInfo<$GamesTable, GameRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GamesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _exePathMeta = const VerificationMeta(
    'exePath',
  );
  @override
  late final GeneratedColumn<String> exePath = GeneratedColumn<String>(
    'exe_path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _folderPathMeta = const VerificationMeta(
    'folderPath',
  );
  @override
  late final GeneratedColumn<String> folderPath = GeneratedColumn<String>(
    'folder_path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _vndbIdMeta = const VerificationMeta('vndbId');
  @override
  late final GeneratedColumn<String> vndbId = GeneratedColumn<String>(
    'vndb_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _addedAtMeta = const VerificationMeta(
    'addedAt',
  );
  @override
  late final GeneratedColumn<int> addedAt = GeneratedColumn<int>(
    'added_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('notStarted'),
  );
  static const VerificationMeta _playSecondsMeta = const VerificationMeta(
    'playSeconds',
  );
  @override
  late final GeneratedColumn<int> playSeconds = GeneratedColumn<int>(
    'play_seconds',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _lastPlayedAtMeta = const VerificationMeta(
    'lastPlayedAt',
  );
  @override
  late final GeneratedColumn<int> lastPlayedAt = GeneratedColumn<int>(
    'last_played_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    exePath,
    folderPath,
    vndbId,
    addedAt,
    status,
    playSeconds,
    lastPlayedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'games';
  @override
  VerificationContext validateIntegrity(
    Insertable<GameRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('exe_path')) {
      context.handle(
        _exePathMeta,
        exePath.isAcceptableOrUnknown(data['exe_path']!, _exePathMeta),
      );
    } else if (isInserting) {
      context.missing(_exePathMeta);
    }
    if (data.containsKey('folder_path')) {
      context.handle(
        _folderPathMeta,
        folderPath.isAcceptableOrUnknown(data['folder_path']!, _folderPathMeta),
      );
    } else if (isInserting) {
      context.missing(_folderPathMeta);
    }
    if (data.containsKey('vndb_id')) {
      context.handle(
        _vndbIdMeta,
        vndbId.isAcceptableOrUnknown(data['vndb_id']!, _vndbIdMeta),
      );
    }
    if (data.containsKey('added_at')) {
      context.handle(
        _addedAtMeta,
        addedAt.isAcceptableOrUnknown(data['added_at']!, _addedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_addedAtMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('play_seconds')) {
      context.handle(
        _playSecondsMeta,
        playSeconds.isAcceptableOrUnknown(
          data['play_seconds']!,
          _playSecondsMeta,
        ),
      );
    }
    if (data.containsKey('last_played_at')) {
      context.handle(
        _lastPlayedAtMeta,
        lastPlayedAt.isAcceptableOrUnknown(
          data['last_played_at']!,
          _lastPlayedAtMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  GameRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return GameRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      exePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}exe_path'],
      )!,
      folderPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}folder_path'],
      )!,
      vndbId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}vndb_id'],
      ),
      addedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}added_at'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      playSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}play_seconds'],
      )!,
      lastPlayedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}last_played_at'],
      ),
    );
  }

  @override
  $GamesTable createAlias(String alias) {
    return $GamesTable(attachedDatabase, alias);
  }
}

class GameRow extends DataClass implements Insertable<GameRow> {
  final int id;
  final String title;
  final String exePath;
  final String folderPath;
  final String? vndbId;
  final int addedAt;
  final String status;
  final int playSeconds;
  final int? lastPlayedAt;
  const GameRow({
    required this.id,
    required this.title,
    required this.exePath,
    required this.folderPath,
    this.vndbId,
    required this.addedAt,
    required this.status,
    required this.playSeconds,
    this.lastPlayedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['title'] = Variable<String>(title);
    map['exe_path'] = Variable<String>(exePath);
    map['folder_path'] = Variable<String>(folderPath);
    if (!nullToAbsent || vndbId != null) {
      map['vndb_id'] = Variable<String>(vndbId);
    }
    map['added_at'] = Variable<int>(addedAt);
    map['status'] = Variable<String>(status);
    map['play_seconds'] = Variable<int>(playSeconds);
    if (!nullToAbsent || lastPlayedAt != null) {
      map['last_played_at'] = Variable<int>(lastPlayedAt);
    }
    return map;
  }

  GamesCompanion toCompanion(bool nullToAbsent) {
    return GamesCompanion(
      id: Value(id),
      title: Value(title),
      exePath: Value(exePath),
      folderPath: Value(folderPath),
      vndbId: vndbId == null && nullToAbsent
          ? const Value.absent()
          : Value(vndbId),
      addedAt: Value(addedAt),
      status: Value(status),
      playSeconds: Value(playSeconds),
      lastPlayedAt: lastPlayedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastPlayedAt),
    );
  }

  factory GameRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return GameRow(
      id: serializer.fromJson<int>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      exePath: serializer.fromJson<String>(json['exePath']),
      folderPath: serializer.fromJson<String>(json['folderPath']),
      vndbId: serializer.fromJson<String?>(json['vndbId']),
      addedAt: serializer.fromJson<int>(json['addedAt']),
      status: serializer.fromJson<String>(json['status']),
      playSeconds: serializer.fromJson<int>(json['playSeconds']),
      lastPlayedAt: serializer.fromJson<int?>(json['lastPlayedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'title': serializer.toJson<String>(title),
      'exePath': serializer.toJson<String>(exePath),
      'folderPath': serializer.toJson<String>(folderPath),
      'vndbId': serializer.toJson<String?>(vndbId),
      'addedAt': serializer.toJson<int>(addedAt),
      'status': serializer.toJson<String>(status),
      'playSeconds': serializer.toJson<int>(playSeconds),
      'lastPlayedAt': serializer.toJson<int?>(lastPlayedAt),
    };
  }

  GameRow copyWith({
    int? id,
    String? title,
    String? exePath,
    String? folderPath,
    Value<String?> vndbId = const Value.absent(),
    int? addedAt,
    String? status,
    int? playSeconds,
    Value<int?> lastPlayedAt = const Value.absent(),
  }) => GameRow(
    id: id ?? this.id,
    title: title ?? this.title,
    exePath: exePath ?? this.exePath,
    folderPath: folderPath ?? this.folderPath,
    vndbId: vndbId.present ? vndbId.value : this.vndbId,
    addedAt: addedAt ?? this.addedAt,
    status: status ?? this.status,
    playSeconds: playSeconds ?? this.playSeconds,
    lastPlayedAt: lastPlayedAt.present ? lastPlayedAt.value : this.lastPlayedAt,
  );
  GameRow copyWithCompanion(GamesCompanion data) {
    return GameRow(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      exePath: data.exePath.present ? data.exePath.value : this.exePath,
      folderPath: data.folderPath.present
          ? data.folderPath.value
          : this.folderPath,
      vndbId: data.vndbId.present ? data.vndbId.value : this.vndbId,
      addedAt: data.addedAt.present ? data.addedAt.value : this.addedAt,
      status: data.status.present ? data.status.value : this.status,
      playSeconds: data.playSeconds.present
          ? data.playSeconds.value
          : this.playSeconds,
      lastPlayedAt: data.lastPlayedAt.present
          ? data.lastPlayedAt.value
          : this.lastPlayedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('GameRow(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('exePath: $exePath, ')
          ..write('folderPath: $folderPath, ')
          ..write('vndbId: $vndbId, ')
          ..write('addedAt: $addedAt, ')
          ..write('status: $status, ')
          ..write('playSeconds: $playSeconds, ')
          ..write('lastPlayedAt: $lastPlayedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    title,
    exePath,
    folderPath,
    vndbId,
    addedAt,
    status,
    playSeconds,
    lastPlayedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is GameRow &&
          other.id == this.id &&
          other.title == this.title &&
          other.exePath == this.exePath &&
          other.folderPath == this.folderPath &&
          other.vndbId == this.vndbId &&
          other.addedAt == this.addedAt &&
          other.status == this.status &&
          other.playSeconds == this.playSeconds &&
          other.lastPlayedAt == this.lastPlayedAt);
}

class GamesCompanion extends UpdateCompanion<GameRow> {
  final Value<int> id;
  final Value<String> title;
  final Value<String> exePath;
  final Value<String> folderPath;
  final Value<String?> vndbId;
  final Value<int> addedAt;
  final Value<String> status;
  final Value<int> playSeconds;
  final Value<int?> lastPlayedAt;
  const GamesCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.exePath = const Value.absent(),
    this.folderPath = const Value.absent(),
    this.vndbId = const Value.absent(),
    this.addedAt = const Value.absent(),
    this.status = const Value.absent(),
    this.playSeconds = const Value.absent(),
    this.lastPlayedAt = const Value.absent(),
  });
  GamesCompanion.insert({
    this.id = const Value.absent(),
    required String title,
    required String exePath,
    required String folderPath,
    this.vndbId = const Value.absent(),
    required int addedAt,
    this.status = const Value.absent(),
    this.playSeconds = const Value.absent(),
    this.lastPlayedAt = const Value.absent(),
  }) : title = Value(title),
       exePath = Value(exePath),
       folderPath = Value(folderPath),
       addedAt = Value(addedAt);
  static Insertable<GameRow> custom({
    Expression<int>? id,
    Expression<String>? title,
    Expression<String>? exePath,
    Expression<String>? folderPath,
    Expression<String>? vndbId,
    Expression<int>? addedAt,
    Expression<String>? status,
    Expression<int>? playSeconds,
    Expression<int>? lastPlayedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (exePath != null) 'exe_path': exePath,
      if (folderPath != null) 'folder_path': folderPath,
      if (vndbId != null) 'vndb_id': vndbId,
      if (addedAt != null) 'added_at': addedAt,
      if (status != null) 'status': status,
      if (playSeconds != null) 'play_seconds': playSeconds,
      if (lastPlayedAt != null) 'last_played_at': lastPlayedAt,
    });
  }

  GamesCompanion copyWith({
    Value<int>? id,
    Value<String>? title,
    Value<String>? exePath,
    Value<String>? folderPath,
    Value<String?>? vndbId,
    Value<int>? addedAt,
    Value<String>? status,
    Value<int>? playSeconds,
    Value<int?>? lastPlayedAt,
  }) {
    return GamesCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      exePath: exePath ?? this.exePath,
      folderPath: folderPath ?? this.folderPath,
      vndbId: vndbId ?? this.vndbId,
      addedAt: addedAt ?? this.addedAt,
      status: status ?? this.status,
      playSeconds: playSeconds ?? this.playSeconds,
      lastPlayedAt: lastPlayedAt ?? this.lastPlayedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (exePath.present) {
      map['exe_path'] = Variable<String>(exePath.value);
    }
    if (folderPath.present) {
      map['folder_path'] = Variable<String>(folderPath.value);
    }
    if (vndbId.present) {
      map['vndb_id'] = Variable<String>(vndbId.value);
    }
    if (addedAt.present) {
      map['added_at'] = Variable<int>(addedAt.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (playSeconds.present) {
      map['play_seconds'] = Variable<int>(playSeconds.value);
    }
    if (lastPlayedAt.present) {
      map['last_played_at'] = Variable<int>(lastPlayedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GamesCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('exePath: $exePath, ')
          ..write('folderPath: $folderPath, ')
          ..write('vndbId: $vndbId, ')
          ..write('addedAt: $addedAt, ')
          ..write('status: $status, ')
          ..write('playSeconds: $playSeconds, ')
          ..write('lastPlayedAt: $lastPlayedAt')
          ..write(')'))
        .toString();
  }
}

class $VnMetadataEntriesTable extends VnMetadataEntries
    with TableInfo<$VnMetadataEntriesTable, VnMetadataRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VnMetadataEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _vndbIdMeta = const VerificationMeta('vndbId');
  @override
  late final GeneratedColumn<String> vndbId = GeneratedColumn<String>(
    'vndb_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _altTitleMeta = const VerificationMeta(
    'altTitle',
  );
  @override
  late final GeneratedColumn<String> altTitle = GeneratedColumn<String>(
    'alt_title',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _releasedMeta = const VerificationMeta(
    'released',
  );
  @override
  late final GeneratedColumn<String> released = GeneratedColumn<String>(
    'released',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lengthMinutesMeta = const VerificationMeta(
    'lengthMinutes',
  );
  @override
  late final GeneratedColumn<int> lengthMinutes = GeneratedColumn<int>(
    'length_minutes',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lengthVotesMeta = const VerificationMeta(
    'lengthVotes',
  );
  @override
  late final GeneratedColumn<int> lengthVotes = GeneratedColumn<int>(
    'length_votes',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lengthRatingMeta = const VerificationMeta(
    'lengthRating',
  );
  @override
  late final GeneratedColumn<int> lengthRating = GeneratedColumn<int>(
    'length_rating',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _developersMeta = const VerificationMeta(
    'developers',
  );
  @override
  late final GeneratedColumn<String> developers = GeneratedColumn<String>(
    'developers',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _coverUrlMeta = const VerificationMeta(
    'coverUrl',
  );
  @override
  late final GeneratedColumn<String> coverUrl = GeneratedColumn<String>(
    'cover_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _coverFileMeta = const VerificationMeta(
    'coverFile',
  );
  @override
  late final GeneratedColumn<String> coverFile = GeneratedColumn<String>(
    'cover_file',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncedAtMeta = const VerificationMeta(
    'syncedAt',
  );
  @override
  late final GeneratedColumn<int> syncedAt = GeneratedColumn<int>(
    'synced_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    vndbId,
    title,
    altTitle,
    released,
    lengthMinutes,
    lengthVotes,
    lengthRating,
    description,
    developers,
    coverUrl,
    coverFile,
    syncedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'vn_metadata';
  @override
  VerificationContext validateIntegrity(
    Insertable<VnMetadataRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('vndb_id')) {
      context.handle(
        _vndbIdMeta,
        vndbId.isAcceptableOrUnknown(data['vndb_id']!, _vndbIdMeta),
      );
    } else if (isInserting) {
      context.missing(_vndbIdMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('alt_title')) {
      context.handle(
        _altTitleMeta,
        altTitle.isAcceptableOrUnknown(data['alt_title']!, _altTitleMeta),
      );
    }
    if (data.containsKey('released')) {
      context.handle(
        _releasedMeta,
        released.isAcceptableOrUnknown(data['released']!, _releasedMeta),
      );
    }
    if (data.containsKey('length_minutes')) {
      context.handle(
        _lengthMinutesMeta,
        lengthMinutes.isAcceptableOrUnknown(
          data['length_minutes']!,
          _lengthMinutesMeta,
        ),
      );
    }
    if (data.containsKey('length_votes')) {
      context.handle(
        _lengthVotesMeta,
        lengthVotes.isAcceptableOrUnknown(
          data['length_votes']!,
          _lengthVotesMeta,
        ),
      );
    }
    if (data.containsKey('length_rating')) {
      context.handle(
        _lengthRatingMeta,
        lengthRating.isAcceptableOrUnknown(
          data['length_rating']!,
          _lengthRatingMeta,
        ),
      );
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('developers')) {
      context.handle(
        _developersMeta,
        developers.isAcceptableOrUnknown(data['developers']!, _developersMeta),
      );
    }
    if (data.containsKey('cover_url')) {
      context.handle(
        _coverUrlMeta,
        coverUrl.isAcceptableOrUnknown(data['cover_url']!, _coverUrlMeta),
      );
    }
    if (data.containsKey('cover_file')) {
      context.handle(
        _coverFileMeta,
        coverFile.isAcceptableOrUnknown(data['cover_file']!, _coverFileMeta),
      );
    }
    if (data.containsKey('synced_at')) {
      context.handle(
        _syncedAtMeta,
        syncedAt.isAcceptableOrUnknown(data['synced_at']!, _syncedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_syncedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {vndbId};
  @override
  VnMetadataRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return VnMetadataRow(
      vndbId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}vndb_id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      altTitle: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}alt_title'],
      ),
      released: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}released'],
      ),
      lengthMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}length_minutes'],
      ),
      lengthVotes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}length_votes'],
      ),
      lengthRating: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}length_rating'],
      ),
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      developers: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}developers'],
      ),
      coverUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cover_url'],
      ),
      coverFile: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cover_file'],
      ),
      syncedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}synced_at'],
      )!,
    );
  }

  @override
  $VnMetadataEntriesTable createAlias(String alias) {
    return $VnMetadataEntriesTable(attachedDatabase, alias);
  }
}

class VnMetadataRow extends DataClass implements Insertable<VnMetadataRow> {
  final String vndbId;
  final String title;
  final String? altTitle;
  final String? released;
  final int? lengthMinutes;
  final int? lengthVotes;
  final int? lengthRating;
  final String? description;
  final String? developers;
  final String? coverUrl;
  final String? coverFile;
  final int syncedAt;
  const VnMetadataRow({
    required this.vndbId,
    required this.title,
    this.altTitle,
    this.released,
    this.lengthMinutes,
    this.lengthVotes,
    this.lengthRating,
    this.description,
    this.developers,
    this.coverUrl,
    this.coverFile,
    required this.syncedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['vndb_id'] = Variable<String>(vndbId);
    map['title'] = Variable<String>(title);
    if (!nullToAbsent || altTitle != null) {
      map['alt_title'] = Variable<String>(altTitle);
    }
    if (!nullToAbsent || released != null) {
      map['released'] = Variable<String>(released);
    }
    if (!nullToAbsent || lengthMinutes != null) {
      map['length_minutes'] = Variable<int>(lengthMinutes);
    }
    if (!nullToAbsent || lengthVotes != null) {
      map['length_votes'] = Variable<int>(lengthVotes);
    }
    if (!nullToAbsent || lengthRating != null) {
      map['length_rating'] = Variable<int>(lengthRating);
    }
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    if (!nullToAbsent || developers != null) {
      map['developers'] = Variable<String>(developers);
    }
    if (!nullToAbsent || coverUrl != null) {
      map['cover_url'] = Variable<String>(coverUrl);
    }
    if (!nullToAbsent || coverFile != null) {
      map['cover_file'] = Variable<String>(coverFile);
    }
    map['synced_at'] = Variable<int>(syncedAt);
    return map;
  }

  VnMetadataEntriesCompanion toCompanion(bool nullToAbsent) {
    return VnMetadataEntriesCompanion(
      vndbId: Value(vndbId),
      title: Value(title),
      altTitle: altTitle == null && nullToAbsent
          ? const Value.absent()
          : Value(altTitle),
      released: released == null && nullToAbsent
          ? const Value.absent()
          : Value(released),
      lengthMinutes: lengthMinutes == null && nullToAbsent
          ? const Value.absent()
          : Value(lengthMinutes),
      lengthVotes: lengthVotes == null && nullToAbsent
          ? const Value.absent()
          : Value(lengthVotes),
      lengthRating: lengthRating == null && nullToAbsent
          ? const Value.absent()
          : Value(lengthRating),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      developers: developers == null && nullToAbsent
          ? const Value.absent()
          : Value(developers),
      coverUrl: coverUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(coverUrl),
      coverFile: coverFile == null && nullToAbsent
          ? const Value.absent()
          : Value(coverFile),
      syncedAt: Value(syncedAt),
    );
  }

  factory VnMetadataRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return VnMetadataRow(
      vndbId: serializer.fromJson<String>(json['vndbId']),
      title: serializer.fromJson<String>(json['title']),
      altTitle: serializer.fromJson<String?>(json['altTitle']),
      released: serializer.fromJson<String?>(json['released']),
      lengthMinutes: serializer.fromJson<int?>(json['lengthMinutes']),
      lengthVotes: serializer.fromJson<int?>(json['lengthVotes']),
      lengthRating: serializer.fromJson<int?>(json['lengthRating']),
      description: serializer.fromJson<String?>(json['description']),
      developers: serializer.fromJson<String?>(json['developers']),
      coverUrl: serializer.fromJson<String?>(json['coverUrl']),
      coverFile: serializer.fromJson<String?>(json['coverFile']),
      syncedAt: serializer.fromJson<int>(json['syncedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'vndbId': serializer.toJson<String>(vndbId),
      'title': serializer.toJson<String>(title),
      'altTitle': serializer.toJson<String?>(altTitle),
      'released': serializer.toJson<String?>(released),
      'lengthMinutes': serializer.toJson<int?>(lengthMinutes),
      'lengthVotes': serializer.toJson<int?>(lengthVotes),
      'lengthRating': serializer.toJson<int?>(lengthRating),
      'description': serializer.toJson<String?>(description),
      'developers': serializer.toJson<String?>(developers),
      'coverUrl': serializer.toJson<String?>(coverUrl),
      'coverFile': serializer.toJson<String?>(coverFile),
      'syncedAt': serializer.toJson<int>(syncedAt),
    };
  }

  VnMetadataRow copyWith({
    String? vndbId,
    String? title,
    Value<String?> altTitle = const Value.absent(),
    Value<String?> released = const Value.absent(),
    Value<int?> lengthMinutes = const Value.absent(),
    Value<int?> lengthVotes = const Value.absent(),
    Value<int?> lengthRating = const Value.absent(),
    Value<String?> description = const Value.absent(),
    Value<String?> developers = const Value.absent(),
    Value<String?> coverUrl = const Value.absent(),
    Value<String?> coverFile = const Value.absent(),
    int? syncedAt,
  }) => VnMetadataRow(
    vndbId: vndbId ?? this.vndbId,
    title: title ?? this.title,
    altTitle: altTitle.present ? altTitle.value : this.altTitle,
    released: released.present ? released.value : this.released,
    lengthMinutes: lengthMinutes.present
        ? lengthMinutes.value
        : this.lengthMinutes,
    lengthVotes: lengthVotes.present ? lengthVotes.value : this.lengthVotes,
    lengthRating: lengthRating.present ? lengthRating.value : this.lengthRating,
    description: description.present ? description.value : this.description,
    developers: developers.present ? developers.value : this.developers,
    coverUrl: coverUrl.present ? coverUrl.value : this.coverUrl,
    coverFile: coverFile.present ? coverFile.value : this.coverFile,
    syncedAt: syncedAt ?? this.syncedAt,
  );
  VnMetadataRow copyWithCompanion(VnMetadataEntriesCompanion data) {
    return VnMetadataRow(
      vndbId: data.vndbId.present ? data.vndbId.value : this.vndbId,
      title: data.title.present ? data.title.value : this.title,
      altTitle: data.altTitle.present ? data.altTitle.value : this.altTitle,
      released: data.released.present ? data.released.value : this.released,
      lengthMinutes: data.lengthMinutes.present
          ? data.lengthMinutes.value
          : this.lengthMinutes,
      lengthVotes: data.lengthVotes.present
          ? data.lengthVotes.value
          : this.lengthVotes,
      lengthRating: data.lengthRating.present
          ? data.lengthRating.value
          : this.lengthRating,
      description: data.description.present
          ? data.description.value
          : this.description,
      developers: data.developers.present
          ? data.developers.value
          : this.developers,
      coverUrl: data.coverUrl.present ? data.coverUrl.value : this.coverUrl,
      coverFile: data.coverFile.present ? data.coverFile.value : this.coverFile,
      syncedAt: data.syncedAt.present ? data.syncedAt.value : this.syncedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('VnMetadataRow(')
          ..write('vndbId: $vndbId, ')
          ..write('title: $title, ')
          ..write('altTitle: $altTitle, ')
          ..write('released: $released, ')
          ..write('lengthMinutes: $lengthMinutes, ')
          ..write('lengthVotes: $lengthVotes, ')
          ..write('lengthRating: $lengthRating, ')
          ..write('description: $description, ')
          ..write('developers: $developers, ')
          ..write('coverUrl: $coverUrl, ')
          ..write('coverFile: $coverFile, ')
          ..write('syncedAt: $syncedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    vndbId,
    title,
    altTitle,
    released,
    lengthMinutes,
    lengthVotes,
    lengthRating,
    description,
    developers,
    coverUrl,
    coverFile,
    syncedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is VnMetadataRow &&
          other.vndbId == this.vndbId &&
          other.title == this.title &&
          other.altTitle == this.altTitle &&
          other.released == this.released &&
          other.lengthMinutes == this.lengthMinutes &&
          other.lengthVotes == this.lengthVotes &&
          other.lengthRating == this.lengthRating &&
          other.description == this.description &&
          other.developers == this.developers &&
          other.coverUrl == this.coverUrl &&
          other.coverFile == this.coverFile &&
          other.syncedAt == this.syncedAt);
}

class VnMetadataEntriesCompanion extends UpdateCompanion<VnMetadataRow> {
  final Value<String> vndbId;
  final Value<String> title;
  final Value<String?> altTitle;
  final Value<String?> released;
  final Value<int?> lengthMinutes;
  final Value<int?> lengthVotes;
  final Value<int?> lengthRating;
  final Value<String?> description;
  final Value<String?> developers;
  final Value<String?> coverUrl;
  final Value<String?> coverFile;
  final Value<int> syncedAt;
  final Value<int> rowid;
  const VnMetadataEntriesCompanion({
    this.vndbId = const Value.absent(),
    this.title = const Value.absent(),
    this.altTitle = const Value.absent(),
    this.released = const Value.absent(),
    this.lengthMinutes = const Value.absent(),
    this.lengthVotes = const Value.absent(),
    this.lengthRating = const Value.absent(),
    this.description = const Value.absent(),
    this.developers = const Value.absent(),
    this.coverUrl = const Value.absent(),
    this.coverFile = const Value.absent(),
    this.syncedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  VnMetadataEntriesCompanion.insert({
    required String vndbId,
    required String title,
    this.altTitle = const Value.absent(),
    this.released = const Value.absent(),
    this.lengthMinutes = const Value.absent(),
    this.lengthVotes = const Value.absent(),
    this.lengthRating = const Value.absent(),
    this.description = const Value.absent(),
    this.developers = const Value.absent(),
    this.coverUrl = const Value.absent(),
    this.coverFile = const Value.absent(),
    required int syncedAt,
    this.rowid = const Value.absent(),
  }) : vndbId = Value(vndbId),
       title = Value(title),
       syncedAt = Value(syncedAt);
  static Insertable<VnMetadataRow> custom({
    Expression<String>? vndbId,
    Expression<String>? title,
    Expression<String>? altTitle,
    Expression<String>? released,
    Expression<int>? lengthMinutes,
    Expression<int>? lengthVotes,
    Expression<int>? lengthRating,
    Expression<String>? description,
    Expression<String>? developers,
    Expression<String>? coverUrl,
    Expression<String>? coverFile,
    Expression<int>? syncedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (vndbId != null) 'vndb_id': vndbId,
      if (title != null) 'title': title,
      if (altTitle != null) 'alt_title': altTitle,
      if (released != null) 'released': released,
      if (lengthMinutes != null) 'length_minutes': lengthMinutes,
      if (lengthVotes != null) 'length_votes': lengthVotes,
      if (lengthRating != null) 'length_rating': lengthRating,
      if (description != null) 'description': description,
      if (developers != null) 'developers': developers,
      if (coverUrl != null) 'cover_url': coverUrl,
      if (coverFile != null) 'cover_file': coverFile,
      if (syncedAt != null) 'synced_at': syncedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  VnMetadataEntriesCompanion copyWith({
    Value<String>? vndbId,
    Value<String>? title,
    Value<String?>? altTitle,
    Value<String?>? released,
    Value<int?>? lengthMinutes,
    Value<int?>? lengthVotes,
    Value<int?>? lengthRating,
    Value<String?>? description,
    Value<String?>? developers,
    Value<String?>? coverUrl,
    Value<String?>? coverFile,
    Value<int>? syncedAt,
    Value<int>? rowid,
  }) {
    return VnMetadataEntriesCompanion(
      vndbId: vndbId ?? this.vndbId,
      title: title ?? this.title,
      altTitle: altTitle ?? this.altTitle,
      released: released ?? this.released,
      lengthMinutes: lengthMinutes ?? this.lengthMinutes,
      lengthVotes: lengthVotes ?? this.lengthVotes,
      lengthRating: lengthRating ?? this.lengthRating,
      description: description ?? this.description,
      developers: developers ?? this.developers,
      coverUrl: coverUrl ?? this.coverUrl,
      coverFile: coverFile ?? this.coverFile,
      syncedAt: syncedAt ?? this.syncedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (vndbId.present) {
      map['vndb_id'] = Variable<String>(vndbId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (altTitle.present) {
      map['alt_title'] = Variable<String>(altTitle.value);
    }
    if (released.present) {
      map['released'] = Variable<String>(released.value);
    }
    if (lengthMinutes.present) {
      map['length_minutes'] = Variable<int>(lengthMinutes.value);
    }
    if (lengthVotes.present) {
      map['length_votes'] = Variable<int>(lengthVotes.value);
    }
    if (lengthRating.present) {
      map['length_rating'] = Variable<int>(lengthRating.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (developers.present) {
      map['developers'] = Variable<String>(developers.value);
    }
    if (coverUrl.present) {
      map['cover_url'] = Variable<String>(coverUrl.value);
    }
    if (coverFile.present) {
      map['cover_file'] = Variable<String>(coverFile.value);
    }
    if (syncedAt.present) {
      map['synced_at'] = Variable<int>(syncedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VnMetadataEntriesCompanion(')
          ..write('vndbId: $vndbId, ')
          ..write('title: $title, ')
          ..write('altTitle: $altTitle, ')
          ..write('released: $released, ')
          ..write('lengthMinutes: $lengthMinutes, ')
          ..write('lengthVotes: $lengthVotes, ')
          ..write('lengthRating: $lengthRating, ')
          ..write('description: $description, ')
          ..write('developers: $developers, ')
          ..write('coverUrl: $coverUrl, ')
          ..write('coverFile: $coverFile, ')
          ..write('syncedAt: $syncedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $GamesTable games = $GamesTable(this);
  late final $VnMetadataEntriesTable vnMetadataEntries =
      $VnMetadataEntriesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    games,
    vnMetadataEntries,
  ];
}

typedef $$GamesTableCreateCompanionBuilder = GamesCompanion Function({
  Value<int> id,
  required String title,
  required String exePath,
  required String folderPath,
  Value<String?> vndbId,
  required int addedAt,
  Value<String> status,
  Value<int> playSeconds,
  Value<int?> lastPlayedAt,
});
typedef $$GamesTableUpdateCompanionBuilder = GamesCompanion Function({
  Value<int> id,
  Value<String> title,
  Value<String> exePath,
  Value<String> folderPath,
  Value<String?> vndbId,
  Value<int> addedAt,
  Value<String> status,
  Value<int> playSeconds,
  Value<int?> lastPlayedAt,
});

class $$GamesTableFilterComposer extends Composer<_$AppDatabase, $GamesTable> {
  $$GamesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get exePath => $composableBuilder(
    column: $table.exePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get folderPath => $composableBuilder(
    column: $table.folderPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get vndbId => $composableBuilder(
    column: $table.vndbId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get addedAt => $composableBuilder(
    column: $table.addedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get playSeconds => $composableBuilder(
    column: $table.playSeconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lastPlayedAt => $composableBuilder(
    column: $table.lastPlayedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$GamesTableOrderingComposer
    extends Composer<_$AppDatabase, $GamesTable> {
  $$GamesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get exePath => $composableBuilder(
    column: $table.exePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get folderPath => $composableBuilder(
    column: $table.folderPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get vndbId => $composableBuilder(
    column: $table.vndbId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get addedAt => $composableBuilder(
    column: $table.addedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get playSeconds => $composableBuilder(
    column: $table.playSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lastPlayedAt => $composableBuilder(
    column: $table.lastPlayedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$GamesTableAnnotationComposer
    extends Composer<_$AppDatabase, $GamesTable> {
  $$GamesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get exePath =>
      $composableBuilder(column: $table.exePath, builder: (column) => column);

  GeneratedColumn<String> get folderPath => $composableBuilder(
    column: $table.folderPath,
    builder: (column) => column,
  );

  GeneratedColumn<String> get vndbId =>
      $composableBuilder(column: $table.vndbId, builder: (column) => column);

  GeneratedColumn<int> get addedAt =>
      $composableBuilder(column: $table.addedAt, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get playSeconds => $composableBuilder(
    column: $table.playSeconds,
    builder: (column) => column,
  );

  GeneratedColumn<int> get lastPlayedAt => $composableBuilder(
    column: $table.lastPlayedAt,
    builder: (column) => column,
  );
}

class $$GamesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $GamesTable,
          GameRow,
          $$GamesTableFilterComposer,
          $$GamesTableOrderingComposer,
          $$GamesTableAnnotationComposer,
          $$GamesTableCreateCompanionBuilder,
          $$GamesTableUpdateCompanionBuilder,
          (GameRow, BaseReferences<_$AppDatabase, $GamesTable, GameRow>),
          GameRow,
          PrefetchHooks Function()
        > {
  $$GamesTableTableManager(_$AppDatabase db, $GamesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$GamesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$GamesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$GamesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> exePath = const Value.absent(),
                Value<String> folderPath = const Value.absent(),
                Value<String?> vndbId = const Value.absent(),
                Value<int> addedAt = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int> playSeconds = const Value.absent(),
                Value<int?> lastPlayedAt = const Value.absent(),
              }) => GamesCompanion(
                id: id,
                title: title,
                exePath: exePath,
                folderPath: folderPath,
                vndbId: vndbId,
                addedAt: addedAt,
                status: status,
                playSeconds: playSeconds,
                lastPlayedAt: lastPlayedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String title,
                required String exePath,
                required String folderPath,
                Value<String?> vndbId = const Value.absent(),
                required int addedAt,
                Value<String> status = const Value.absent(),
                Value<int> playSeconds = const Value.absent(),
                Value<int?> lastPlayedAt = const Value.absent(),
              }) => GamesCompanion.insert(
                id: id,
                title: title,
                exePath: exePath,
                folderPath: folderPath,
                vndbId: vndbId,
                addedAt: addedAt,
                status: status,
                playSeconds: playSeconds,
                lastPlayedAt: lastPlayedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$GamesTable, GameRow>(table),
                  BaseReferences<_$AppDatabase, $GamesTable, GameRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$GamesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $GamesTable,
      GameRow,
      $$GamesTableFilterComposer,
      $$GamesTableOrderingComposer,
      $$GamesTableAnnotationComposer,
      $$GamesTableCreateCompanionBuilder,
      $$GamesTableUpdateCompanionBuilder,
      (GameRow, BaseReferences<_$AppDatabase, $GamesTable, GameRow>),
      GameRow,
      PrefetchHooks Function()
    >;
typedef $$VnMetadataEntriesTableCreateCompanionBuilder =
    VnMetadataEntriesCompanion Function({
      required String vndbId,
      required String title,
      Value<String?> altTitle,
      Value<String?> released,
      Value<int?> lengthMinutes,
      Value<int?> lengthVotes,
      Value<int?> lengthRating,
      Value<String?> description,
      Value<String?> developers,
      Value<String?> coverUrl,
      Value<String?> coverFile,
      required int syncedAt,
      Value<int> rowid,
    });
typedef $$VnMetadataEntriesTableUpdateCompanionBuilder =
    VnMetadataEntriesCompanion Function({
      Value<String> vndbId,
      Value<String> title,
      Value<String?> altTitle,
      Value<String?> released,
      Value<int?> lengthMinutes,
      Value<int?> lengthVotes,
      Value<int?> lengthRating,
      Value<String?> description,
      Value<String?> developers,
      Value<String?> coverUrl,
      Value<String?> coverFile,
      Value<int> syncedAt,
      Value<int> rowid,
    });

class $$VnMetadataEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $VnMetadataEntriesTable> {
  $$VnMetadataEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get vndbId => $composableBuilder(
    column: $table.vndbId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get altTitle => $composableBuilder(
    column: $table.altTitle,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get released => $composableBuilder(
    column: $table.released,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lengthMinutes => $composableBuilder(
    column: $table.lengthMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lengthVotes => $composableBuilder(
    column: $table.lengthVotes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lengthRating => $composableBuilder(
    column: $table.lengthRating,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get developers => $composableBuilder(
    column: $table.developers,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get coverUrl => $composableBuilder(
    column: $table.coverUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get coverFile => $composableBuilder(
    column: $table.coverFile,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get syncedAt => $composableBuilder(
    column: $table.syncedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$VnMetadataEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $VnMetadataEntriesTable> {
  $$VnMetadataEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get vndbId => $composableBuilder(
    column: $table.vndbId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get altTitle => $composableBuilder(
    column: $table.altTitle,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get released => $composableBuilder(
    column: $table.released,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lengthMinutes => $composableBuilder(
    column: $table.lengthMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lengthVotes => $composableBuilder(
    column: $table.lengthVotes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lengthRating => $composableBuilder(
    column: $table.lengthRating,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get developers => $composableBuilder(
    column: $table.developers,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get coverUrl => $composableBuilder(
    column: $table.coverUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get coverFile => $composableBuilder(
    column: $table.coverFile,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get syncedAt => $composableBuilder(
    column: $table.syncedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$VnMetadataEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $VnMetadataEntriesTable> {
  $$VnMetadataEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get vndbId =>
      $composableBuilder(column: $table.vndbId, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get altTitle =>
      $composableBuilder(column: $table.altTitle, builder: (column) => column);

  GeneratedColumn<String> get released =>
      $composableBuilder(column: $table.released, builder: (column) => column);

  GeneratedColumn<int> get lengthMinutes => $composableBuilder(
    column: $table.lengthMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<int> get lengthVotes => $composableBuilder(
    column: $table.lengthVotes,
    builder: (column) => column,
  );

  GeneratedColumn<int> get lengthRating => $composableBuilder(
    column: $table.lengthRating,
    builder: (column) => column,
  );

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get developers => $composableBuilder(
    column: $table.developers,
    builder: (column) => column,
  );

  GeneratedColumn<String> get coverUrl =>
      $composableBuilder(column: $table.coverUrl, builder: (column) => column);

  GeneratedColumn<String> get coverFile =>
      $composableBuilder(column: $table.coverFile, builder: (column) => column);

  GeneratedColumn<int> get syncedAt =>
      $composableBuilder(column: $table.syncedAt, builder: (column) => column);
}

class $$VnMetadataEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $VnMetadataEntriesTable,
          VnMetadataRow,
          $$VnMetadataEntriesTableFilterComposer,
          $$VnMetadataEntriesTableOrderingComposer,
          $$VnMetadataEntriesTableAnnotationComposer,
          $$VnMetadataEntriesTableCreateCompanionBuilder,
          $$VnMetadataEntriesTableUpdateCompanionBuilder,
          (
            VnMetadataRow,
            BaseReferences<
              _$AppDatabase,
              $VnMetadataEntriesTable,
              VnMetadataRow
            >,
          ),
          VnMetadataRow,
          PrefetchHooks Function()
        > {
  $$VnMetadataEntriesTableTableManager(
    _$AppDatabase db,
    $VnMetadataEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VnMetadataEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VnMetadataEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$VnMetadataEntriesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> vndbId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String?> altTitle = const Value.absent(),
                Value<String?> released = const Value.absent(),
                Value<int?> lengthMinutes = const Value.absent(),
                Value<int?> lengthVotes = const Value.absent(),
                Value<int?> lengthRating = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<String?> developers = const Value.absent(),
                Value<String?> coverUrl = const Value.absent(),
                Value<String?> coverFile = const Value.absent(),
                Value<int> syncedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VnMetadataEntriesCompanion(
                vndbId: vndbId,
                title: title,
                altTitle: altTitle,
                released: released,
                lengthMinutes: lengthMinutes,
                lengthVotes: lengthVotes,
                lengthRating: lengthRating,
                description: description,
                developers: developers,
                coverUrl: coverUrl,
                coverFile: coverFile,
                syncedAt: syncedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String vndbId,
                required String title,
                Value<String?> altTitle = const Value.absent(),
                Value<String?> released = const Value.absent(),
                Value<int?> lengthMinutes = const Value.absent(),
                Value<int?> lengthVotes = const Value.absent(),
                Value<int?> lengthRating = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<String?> developers = const Value.absent(),
                Value<String?> coverUrl = const Value.absent(),
                Value<String?> coverFile = const Value.absent(),
                required int syncedAt,
                Value<int> rowid = const Value.absent(),
              }) => VnMetadataEntriesCompanion.insert(
                vndbId: vndbId,
                title: title,
                altTitle: altTitle,
                released: released,
                lengthMinutes: lengthMinutes,
                lengthVotes: lengthVotes,
                lengthRating: lengthRating,
                description: description,
                developers: developers,
                coverUrl: coverUrl,
                coverFile: coverFile,
                syncedAt: syncedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$VnMetadataEntriesTable, VnMetadataRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $VnMetadataEntriesTable,
                    VnMetadataRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$VnMetadataEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $VnMetadataEntriesTable,
      VnMetadataRow,
      $$VnMetadataEntriesTableFilterComposer,
      $$VnMetadataEntriesTableOrderingComposer,
      $$VnMetadataEntriesTableAnnotationComposer,
      $$VnMetadataEntriesTableCreateCompanionBuilder,
      $$VnMetadataEntriesTableUpdateCompanionBuilder,
      (
        VnMetadataRow,
        BaseReferences<_$AppDatabase, $VnMetadataEntriesTable, VnMetadataRow>,
      ),
      VnMetadataRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$GamesTableTableManager get games =>
      $$GamesTableTableManager(_db, _db.games);
  $$VnMetadataEntriesTableTableManager get vnMetadataEntries =>
      $$VnMetadataEntriesTableTableManager(_db, _db.vnMetadataEntries);
}
