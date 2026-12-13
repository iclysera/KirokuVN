import 'dart:async';

import 'package:kirokuvn/core/launcher/game_launcher.dart';
import 'package:kirokuvn/core/models/game.dart';
import 'package:kirokuvn/core/repositories/library_repository.dart';

/// Launches a game and records when it was played and for how long.
///
/// Limits (see docs/USER_FLOW.md, section 2.5): time is the lifetime of the
/// process we started, so games that start through a small launcher which
/// exits at once are not measured, and a session is lost if KirokuVN is
/// closed while the game runs.
class PlayTracker {
  PlayTracker({
    required this._launcher,
    required this._repository,
    DateTime Function()? now,
    this.minimumSession = const Duration(minutes: 1),
  }) : _now = now ?? DateTime.now;

  final GameLauncher _launcher;
  final LibraryRepository _repository;
  final DateTime Function() _now;

  /// Shorter sessions are not counted: they are accidental launches or a
  /// launcher stub that exited at once.
  final Duration minimumSession;

  /// Starts [game] and returns as soon as it is running; the session is
  /// recorded in the background when the game ends.
  /// Throws [GameLaunchException] if the game cannot be started.
  Future<void> play(Game game) async {
    final run = await _launcher.launch(game);
    final started = _now();
    try {
      await _repository.recordLaunch(game.id, started);
    } on Exception {
      // The game is running; failing to note the launch must not hide that.
    }
    unawaited(_finish(game.id, run, started));
  }

  Future<void> _finish(int gameId, RunningGame run, DateTime started) async {
    try {
      await run.ended;
      final played = _now().difference(started);
      if (played >= minimumSession) {
        await _repository.addPlayTime(gameId, played);
      }
    } on Exception {
      // The app is closing or the database is gone: nothing to save.
    }
  }
}
