import 'package:drift/drift.dart';

@DataClassName('GameRow')
class Games extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text()();
  TextColumn get exePath => text()();
  TextColumn get folderPath => text()();
  TextColumn get vndbId => text().nullable()();
  IntColumn get addedAt => integer()(); // unix seconds
  TextColumn get status =>
      text().withDefault(const Constant('notStarted'))(); // PlayStatus.name
  IntColumn get playSeconds => integer().withDefault(const Constant(0))();
  IntColumn get lastPlayedAt => integer().nullable()(); // unix seconds
}

@DataClassName('VnMetadataRow')
class VnMetadataEntries extends Table {
  @override
  String get tableName => 'vn_metadata';

  TextColumn get vndbId => text()();
  TextColumn get title => text()();
  TextColumn get altTitle => text().nullable()();
  TextColumn get released => text().nullable()();
  IntColumn get lengthMinutes => integer().nullable()();
  IntColumn get lengthVotes => integer().nullable()();
  IntColumn get lengthRating => integer().nullable()();
  TextColumn get description => text().nullable()();
  TextColumn get developers => text().nullable()(); // JSON array of names
  TextColumn get coverUrl => text().nullable()();
  TextColumn get coverFile => text().nullable()();
  IntColumn get syncedAt => integer()(); // unix seconds

  @override
  Set<Column> get primaryKey => {vndbId};
}
