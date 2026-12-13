import 'package:kirokuvn/core/models/play_status.dart';

/// A game in the user's library. Owned by the user, never overwritten by sync.
class Game {
  const Game({
    required this.id,
    required this.title,
    required this.exePath,
    required this.folderPath,
    required this.addedAt,
    this.vndbId,
    this.status = PlayStatus.notStarted,
    this.playSeconds = 0,
    this.lastPlayedAt,
  });

  final int id;
  final String title;
  final String exePath;
  final PlayStatus status;

  /// Total measured play time. Only sessions KirokuVN could measure count.
  final int playSeconds;
  final DateTime? lastPlayedAt;

  /// Working directory used when launching the game.
  final String folderPath;

  /// VNDB id such as `v17`. Null while the game is not linked.
  final String? vndbId;
  final DateTime addedAt;

  /// Play fields cannot be changed here: they change only through
  /// `LibraryRepository` (status, launches, play time).
  Game copyWith({
    String? title,
    String? exePath,
    String? folderPath,
    String? vndbId,
    bool clearVndbId = false,
  }) {
    return Game(
      id: id,
      title: title ?? this.title,
      exePath: exePath ?? this.exePath,
      folderPath: folderPath ?? this.folderPath,
      vndbId: clearVndbId ? null : (vndbId ?? this.vndbId),
      addedAt: addedAt,
      status: status,
      playSeconds: playSeconds,
      lastPlayedAt: lastPlayedAt,
    );
  }
}
