import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:kirokuvn/core/launcher/game_launcher.dart';
import 'package:kirokuvn/core/models/game.dart';
import 'package:kirokuvn/platform/windows/windows_game_launcher.dart';

Game _game(String exe, String folder) => Game(
  id: 1,
  title: 'Test',
  exePath: exe,
  folderPath: folder,
  addedAt: DateTime(2026),
);

void main() {
  late Directory dir;
  late String exe;

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('kirokuvn_test');
    exe = '${dir.path}${Platform.pathSeparator}game.exe';
    await File(exe).writeAsString('not a real executable');
  });

  tearDown(() => dir.delete(recursive: true));

  test('starts the exe with the game folder as working directory', () async {
    String? startedExe;
    String? startedDir;
    final launcher = WindowsGameLauncher(
      start: (e, d) async {
        startedExe = e;
        startedDir = d;
        return RunningGame(Future.value());
      },
    );

    await launcher.launch(_game(exe, dir.path));

    expect(startedExe, exe);
    expect(startedDir, dir.path);
  });

  test('reports a missing executable without starting anything', () async {
    final launcher = WindowsGameLauncher(
      start: (_, _) async => fail('should not start'),
    );

    expect(
      () => launcher.launch(_game(r'C:\does\not\exist.exe', dir.path)),
      throwsA(
        isA<GameLaunchException>().having(
          (e) => e.failure,
          'failure',
          LaunchFailure.exeNotFound,
        ),
      ),
    );
  });

  test('reports a missing game folder', () async {
    final launcher = WindowsGameLauncher(
      start: (_, _) async => fail('should not start'),
    );

    expect(
      () => launcher.launch(_game(exe, r'C:\does\not\exist')),
      throwsA(
        isA<GameLaunchException>().having(
          (e) => e.failure,
          'failure',
          LaunchFailure.folderNotFound,
        ),
      ),
    );
  });

  test('wraps a process failure in a GameLaunchException', () async {
    final launcher = WindowsGameLauncher(
      start: (_, _) async =>
          throw const ProcessException('game.exe', [], 'access denied', 5),
    );

    expect(
      () => launcher.launch(_game(exe, dir.path)),
      throwsA(
        isA<GameLaunchException>().having(
          (e) => e.failure,
          'failure',
          LaunchFailure.startFailed,
        ),
      ),
    );
  });
}
