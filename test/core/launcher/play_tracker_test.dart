import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kirokuvn/core/database/app_database.dart';
import 'package:kirokuvn/core/launcher/game_launcher.dart';
import 'package:kirokuvn/core/launcher/play_tracker.dart';
import 'package:kirokuvn/core/models/game.dart';
import 'package:kirokuvn/core/models/play_status.dart';
import 'package:kirokuvn/core/repositories/library_repository.dart';

import '../../helpers/fakes.dart';
import '../../helpers/test_services.dart';

void main() {
  late AppDatabase db;
  late FakeGameLauncher launcher;
  late LibraryRepository repo;
  late DateTime clock;
  late PlayTracker tracker;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    launcher = FakeGameLauncher();
    repo = testServices(db: db).repository;
    clock = DateTime(2026, 1, 1, 20);
    tracker = PlayTracker(
      launcher: launcher,
      repository: repo,
      now: () => clock,
    );
  });

  tearDown(() => db.close());

  Future<Game> addGame() async {
    await repo.addGame(title: 'x', exePath: 'a.exe', folderPath: '.');
    return (await db.getGames()).single;
  }

  Future<Game> reload(Game game) async => (await db.getGame(game.id))!;

  Future<void> endAfter(Duration played) async {
    clock = clock.add(played);
    launcher.runs.single.complete();
    await pumpEventQueue(times: 50);
  }

  test(
    'a launch records the time and starts a game that was not started',
    () async {
      final game = await addGame();

      await tracker.play(game);

      final saved = await reload(game);
      expect(saved.status, PlayStatus.playing);
      expect(saved.lastPlayedAt, clock);
    },
  );

  test('a status the user chose is kept on launch', () async {
    final game = await addGame();
    await repo.setStatus(game.id, PlayStatus.completed);

    await tracker.play(game);

    expect((await reload(game)).status, PlayStatus.completed);
  });

  test('the length of the session is added when the game ends', () async {
    final game = await addGame();
    await tracker.play(game);

    await endAfter(const Duration(minutes: 90));

    expect((await reload(game)).playSeconds, 5400);
  });

  test('sessions add up', () async {
    final game = await addGame();
    await tracker.play(game);
    await endAfter(const Duration(minutes: 10));
    launcher.runs.clear();

    await tracker.play(game);
    await endAfter(const Duration(minutes: 5));

    expect((await reload(game)).playSeconds, 900);
  });

  test('a session shorter than the minimum is not counted', () async {
    final game = await addGame();
    await tracker.play(game);

    await endAfter(const Duration(seconds: 20));

    expect((await reload(game)).playSeconds, 0);
  });

  test('a game that cannot start changes nothing', () async {
    final game = await addGame();
    launcher.error = const GameLaunchException(
      LaunchFailure.startFailed,
      'denied',
    );

    await expectLater(tracker.play(game), throwsA(isA<GameLaunchException>()));

    final saved = await reload(game);
    expect(saved.status, PlayStatus.notStarted);
    expect(saved.lastPlayedAt, isNull);
  });
}
