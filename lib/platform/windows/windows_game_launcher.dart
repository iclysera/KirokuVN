import 'dart:io';

import 'package:kirokuvn/core/launcher/game_launcher.dart';
import 'package:kirokuvn/core/models/game.dart';

/// Starts [executable] with [workingDirectory] as its working directory.
typedef ProcessStarter = Future<RunningGame> Function(
  String executable,
  String workingDirectory,
);

/// Launches games on Windows (see docs/USER_FLOW.md, section 2.5).
class WindowsGameLauncher implements GameLauncher {
  WindowsGameLauncher({ProcessStarter? start})
    : _start = start ?? _startProcess;

  final ProcessStarter _start;

  @override
  Future<RunningGame> launch(Game game) async {
    if (!await File(game.exePath).exists()) {
      throw GameLaunchException(
        LaunchFailure.exeNotFound,
        'Game executable not found: ${game.exePath}',
      );
    }
    if (!await Directory(game.folderPath).exists()) {
      throw GameLaunchException(
        LaunchFailure.folderNotFound,
        'Game folder not found: ${game.folderPath}',
      );
    }

    try {
      return await _start(game.exePath, game.folderPath);
    } on ProcessException catch (e) {
      throw GameLaunchException(
        LaunchFailure.startFailed,
        'Could not start the game: ${e.message}',
      );
    }
  }

  static Future<RunningGame> _startProcess(
    String executable,
    String workingDirectory,
  ) async {
    // Not detached: we need the exit code future to know when the game ends.
    // The game keeps running on its own if KirokuVN is closed.
    final process = await Process.start(
      executable,
      const [],
      workingDirectory: workingDirectory,
      mode: ProcessStartMode.inheritStdio,
    );
    return RunningGame(process.exitCode);
  }
}
