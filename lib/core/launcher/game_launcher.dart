import 'package:kirokuvn/core/models/game.dart';

/// Why a launch failed. The UI maps these to user-facing messages.
enum LaunchFailure { exeNotFound, folderNotFound, startFailed }

/// Thrown by [GameLauncher.launch]. The launcher never crashes the app;
/// it always reports problems through this exception.
class GameLaunchException implements Exception {
  const GameLaunchException(this.failure, this.message);

  final LaunchFailure failure;
  final String message;

  @override
  String toString() => 'GameLaunchException: $message';
}

/// A game that was started. [ended] completes when its process exits.
class RunningGame {
  const RunningGame(this.ended);

  final Future<void> ended;
}

abstract interface class GameLauncher {
  /// Starts [game] and returns as soon as the process has been spawned.
  /// Throws [GameLaunchException] if it cannot be started.
  Future<RunningGame> launch(Game game);
}
