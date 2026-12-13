import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kirokuvn/core/database/app_database.dart';
import 'package:kirokuvn/core/models/vn_metadata.dart';
import 'package:kirokuvn/core/models/play_status.dart';
import 'package:drift/drift.dart' show driftRuntimeOptions;

void main() {
  late AppDatabase db;

  setUp(() => db = AppDatabase(NativeDatabase.memory()));
  tearDown(() => db.close());

  test('inserts and reads a game without a VNDB link', () async {
    await db.insertGame(
      title: 'Test Game',
      exePath: r'C:\Games\Test\game.exe',
      folderPath: r'C:\Games\Test',
    );

    final games = await db.watchGames().first;
    expect(games.single.title, 'Test Game');
    expect(games.single.vndbId, isNull);
  });

  test('deletes a game', () async {
    final id = await db.insertGame(
      title: 'Temp',
      exePath: 'a.exe',
      folderPath: '.',
    );
    await db.deleteGame(id);
    expect(await db.watchGames().first, isEmpty);
  });

  test('upserts metadata and keeps nullable fields null', () async {
    final meta = VnMetadata(
      vndbId: 'v17',
      title: 'Ever17',
      developers: const ['KID'],
      syncedAt: DateTime.now(),
    );
    await db.upsertMetadata(meta);
    await db.upsertMetadata(meta); // second call must update, not fail

    final stored = await db.getMetadata('v17');
    expect(stored?.title, 'Ever17');
    expect(stored?.developers, ['KID']);
    expect(stored?.description, isNull);
  });

  test('migrates a version 1 database and keeps its games', () async {
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
    final old = AppDatabase(
      NativeDatabase.memory(
        setup: (raw) {
          raw.execute(
            'CREATE TABLE games (id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL, '
            'title TEXT NOT NULL, exe_path TEXT NOT NULL, '
            'folder_path TEXT NOT NULL, vndb_id TEXT NULL, '
            'added_at INTEGER NOT NULL)',
          );
          raw.execute(
            "INSERT INTO games (title, exe_path, folder_path, added_at) "
            "VALUES ('Old', 'a.exe', '.', 1700000000)",
          );
          raw.execute('PRAGMA user_version = 1');
        },
      ),
    );
    addTearDown(old.close);

    final game = (await old.getGames()).single;

    expect(game.title, 'Old');
    expect(game.status, PlayStatus.notStarted);
    expect(game.playSeconds, 0);
    expect(game.lastPlayedAt, isNull);
  });

  test('editing a game does not overwrite its play data', () async {
    final id = await db.insertGame(
      title: 'T',
      exePath: 'a.exe',
      folderPath: '.',
    );
    final stale = (await db.getGame(id))!; // as an edit page would hold it

    await db.addPlayTime(id, 600);
    await db.setStatus(id, PlayStatus.completed);
    await db.updateGame(stale.copyWith(title: 'Renamed'));

    final saved = (await db.getGame(id))!;
    expect(saved.title, 'Renamed');
    expect(saved.playSeconds, 600);
    expect(saved.status, PlayStatus.completed);
  });
}
