import 'package:kirokuvn/core/launcher/game_launcher.dart';
import 'package:kirokuvn/core/models/game.dart';
import 'package:kirokuvn/core/system/external_links.dart';

import 'dart:async';

class FakeGameLauncher implements GameLauncher {
  final launched = <Game>[];

  /// One per launch; complete one to make that game "exit".
  final runs = <Completer<void>>[];
  GameLaunchException? error;

  @override
  Future<RunningGame> launch(Game game) async {
    final failure = error;
    if (failure != null) throw failure;
    launched.add(game);
    final run = Completer<void>();
    runs.add(run);
    return RunningGame(run.future);
  }
}

class FakeExternalLinks implements ExternalLinks {
  final opened = <Uri>[];
  bool succeeds = true;

  @override
  Future<bool> open(Uri url) async {
    opened.add(url);
    return succeeds;
  }
}
