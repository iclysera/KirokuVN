import 'package:kirokuvn/core/database/app_database.dart';
import 'package:kirokuvn/core/models/game.dart';
import 'package:kirokuvn/core/models/library_entry.dart';
import 'package:kirokuvn/core/vndb/vn_search_result.dart';
import 'package:kirokuvn/core/vndb/vndb_client.dart';
import 'package:kirokuvn/core/vndb/vndb_exception.dart';
import 'package:kirokuvn/core/covers/cover_store.dart';
import 'package:kirokuvn/core/models/vn_metadata.dart';
import 'package:kirokuvn/core/library/path_key.dart';
import 'package:kirokuvn/core/models/play_status.dart';
import 'package:path/path.dart' as p;

/// Result of adding a game.
class AddGameResult {
  const AddGameResult({required this.gameId, required this.metadataSynced});

  final int gameId;

  /// False when the game has no VNDB link yet, or VNDB could not be reached.
  /// The game is saved either way and can be synced later.
  final bool metadataSynced;
}

/// Combines the local database and the VNDB client. The UI talks to this
/// class only (see docs/ARCHITECTURE.md).
class LibraryRepository {
  LibraryRepository({
    required AppDatabase database,
    required this._vndb,
    required this._covers,
    p.Context? pathContext,
  }) : _db = database,
       _path = pathContext ?? p.context;

  final AppDatabase _db;
  final VndbClient _vndb;
  final CoverStore _covers;
  final p.Context _path;

  /// The library, read from the local database only, so it works offline.
  Stream<List<LibraryEntry>> watchLibrary() => _db.watchLibrary();

  /// One library entry, or null once it has been removed.
  Stream<LibraryEntry?> watchEntry(int gameId) {
    return watchLibrary().map((entries) {
      for (final entry in entries) {
        if (entry.game.id == gameId) return entry;
      }
      return null;
    });
  }

  /// Searches VNDB. Throws [VndbException] on failure.
  Future<List<VnSearchResult>> searchVndb(String query) =>
      _vndb.searchVn(query);

  /// Saves a game. If [vndbId] is given, tries to fetch its metadata, but a
  /// VNDB failure never prevents the game from being saved.
  Future<AddGameResult> addGame({
    required String title,
    required String exePath,
    required String folderPath,
    String? vndbId,
  }) async {
    final id = await _db.insertGame(
      title: title,
      exePath: exePath,
      folderPath: folderPath,
      vndbId: vndbId,
    );
    final synced = vndbId != null && await _trySync(vndbId);
    return AddGameResult(gameId: id, metadataSynced: synced);
  }

  /// Links an existing game to a VN and fetches its metadata.
  /// Returns false if the link was saved but VNDB could not be reached.
  Future<bool> linkGame(int gameId, String vndbId) async {
    final game = await _db.getGame(gameId);
    if (game == null) {
      throw ArgumentError.value(gameId, 'gameId', 'No such game');
    }
    await _db.updateGame(game.copyWith(vndbId: vndbId));
    return _trySync(vndbId);
  }

  /// Saves the edited fields of a game, including a changed or removed VNDB
  /// link. Metadata is fetched only when the game is linked and that VN is
  /// not cached yet. Returns false if the game is linked but its metadata
  /// could not be fetched (the edit is saved either way).
  Future<bool> saveEdits(Game updated) async {
    await _db.updateGame(updated);
    final vndbId = updated.vndbId;
    if (vndbId == null) return true;
    if (await _db.getMetadata(vndbId) != null) return true;
    return _trySync(vndbId);
  }

  /// Fetches fresh metadata and replaces the cache row. Only the cache is
  /// touched, never user-owned data. If the request fails, the old cache
  /// stays as it was and a [VndbException] is thrown.
  Future<void> syncMetadata(String vndbId) async {
    final fresh = await _vndb.fetchMetadata(vndbId);
    if (fresh == null) {
      throw VndbException('VNDB has no entry with id $vndbId.');
    }
    final existing = await _db.getMetadata(vndbId);
    final coverFile = await _coverFileFor(fresh, existing);
    await _db.upsertMetadata(fresh.withCoverFile(coverFile));
  }

  Future<bool> updateGame(Game game) => _db.updateGame(game);
  Future<void> setStatus(int gameId, PlayStatus status) =>
      _db.setStatus(gameId, status);

  Future<void> recordLaunch(int gameId, DateTime at) =>
      _db.recordLaunch(gameId, at);

  Future<void> addPlayTime(int gameId, Duration played) =>
      _db.addPlayTime(gameId, played.inSeconds);

  /// The game that already uses [exePath], if any. Paths are compared the
  /// way the OS does (on Windows: ignoring case and slash direction).
  Future<Game?> findGameByExe(String exePath) async {
    final key = pathKey(exePath, context: _path);
    for (final game in await _db.getGames()) {
      if (pathKey(game.exePath, context: _path) == key) return game;
    }
    return null;
  }

  /// Removes the entry from the library. Game files on disk are never touched.
  Future<void> removeGame(int id) => _db.deleteGame(id);

  /// Local path of the cover for [meta], or null (show a placeholder).
  /// If the local file is missing, tries to download it again; a failure
  /// just returns null.
  Future<String?> resolveCover(VnMetadata meta) async {
    final file = meta.coverFile;
    if (file != null) {
      final path = await _covers.pathOf(file);
      if (path != null) return path;
    }
    final url = meta.coverUrl;
    if (url == null) return null;

    final name = await _covers.download(url);
    if (name == null) return null;
    await _db.upsertMetadata(meta.withCoverFile(name));
    return _covers.pathOf(name);
  }

  /// Keeps the existing local cover if the URL is unchanged and the file is
  /// still there; otherwise downloads it. Null if there is no cover or the
  /// download failed (it is retried by [resolveCover] later).
  Future<String?> _coverFileFor(VnMetadata fresh, VnMetadata? existing) async {
    final url = fresh.coverUrl;
    if (url == null) return null;

    final kept = existing?.coverFile;
    if (kept != null &&
        existing?.coverUrl == url &&
        await _covers.pathOf(kept) != null) {
      return kept;
    }
    return _covers.download(url);
  }

  Future<bool> _trySync(String vndbId) async {
    try {
      await syncMetadata(vndbId);
      return true;
    } on VndbException {
      return false;
    }
  }
}
