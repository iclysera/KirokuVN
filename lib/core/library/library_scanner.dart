import 'package:kirokuvn/core/repositories/library_repository.dart';
import 'package:kirokuvn/core/system/folder_scanner.dart';
import 'package:kirokuvn/core/titles/title_guesser.dart';
import 'package:path/path.dart' as p;

/// A game folder found by a scan, ready to be shown to the user.
class ScanCandidate {
  const ScanCandidate({
    required this.folderPath,
    required this.title,
    required this.exePaths,
    required this.suggestedExe,
    required this.alreadyInLibrary,
  });

  final String folderPath;

  /// Guessed from the folder name.
  final String title;

  /// Usable `.exe` files (installers and similar are already removed).
  final List<String> exePaths;

  /// The `.exe` to use without asking, or null if the user must choose.
  final String? suggestedExe;

  /// True when any of the `.exe` files is already in the library.
  final bool alreadyInLibrary;
}

/// A candidate together with the `.exe` the user chose for it.
class ScanPick {
  const ScanPick(this.candidate, this.exePath);

  final ScanCandidate candidate;
  final String exePath;
}

/// Finds games in a folder and adds the ones the user picks (see
/// docs/USER_FLOW.md, section 2.6). Games are added without a VNDB link.
class LibraryScanner {
  LibraryScanner({
    required this._scanner,
    required this._repository,
    p.Context? pathContext,
  }) : _path = pathContext ?? p.context,
       _guesser = TitleGuesser(context: pathContext);

  /// File name starts that mark an `.exe` as an installer or helper.
  static const _junkPrefixes = [
    'unins',
    'vcredist',
    'vc_redist',
    'dxsetup',
    'dotnet',
    'unitycrashhandler',
  ];

  static final _notLetterOrDigit = RegExp(r'[^\p{L}\p{N}]', unicode: true);

  final FolderScanner _scanner;
  final LibraryRepository _repository;
  final p.Context _path;
  final TitleGuesser _guesser;

  /// Scans [parentFolder]. Throws [FolderScanException] if it cannot be read.
  Future<List<ScanCandidate>> scan(String parentFolder) async {
    final folders = await _scanner.scan(parentFolder);
    final candidates = <ScanCandidate>[];

    for (final folder in folders) {
      final exes = [
        for (final exe in folder.exePaths)
          if (!_isJunk(exe)) exe,
      ]..sort(_byName);
      if (exes.isEmpty) continue;

      candidates.add(
        ScanCandidate(
          folderPath: folder.folderPath,
          title: _titleOf(folder.folderPath, exes.first),
          exePaths: exes,
          suggestedExe: _suggest(folder.folderPath, exes),
          alreadyInLibrary: await _anyInLibrary(exes),
        ),
      );
    }

    candidates.sort(
      (a, b) => a.title.toLowerCase().compareTo(b.title.toLowerCase()),
    );
    return candidates;
  }

  /// Adds the picked games, one by one. A game that cannot be saved does not
  /// stop the others. Never throws.
  Future<({int added, int failed})> addAll(List<ScanPick> picks) async {
    var added = 0;
    var failed = 0;
    for (final pick in picks) {
      try {
        await _repository.addGame(
          title: pick.candidate.title,
          exePath: pick.exePath,
          folderPath: pick.candidate.folderPath,
        );
        added++;
      } on Exception {
        failed++;
      }
    }
    return (added: added, failed: failed);
  }

  bool _isJunk(String exe) {
    final name = _path.basenameWithoutExtension(exe).toLowerCase();
    return _junkPrefixes.any(name.startsWith);
  }

  int _byName(String a, String b) => _path
      .basename(a)
      .toLowerCase()
      .compareTo(_path.basename(b).toLowerCase());

  String _titleOf(String folderPath, String exePath) {
    final guesses = _guesser.suggest(exePath: exePath, folderPath: folderPath);
    return guesses.isEmpty
        ? _path.basenameWithoutExtension(exePath)
        : guesses.first.text;
  }

  /// The only `.exe`, or the one named like the folder; otherwise null.
  String? _suggest(String folderPath, List<String> exes) {
    if (exes.length == 1) return exes.first;
    final folderKey = _squash(_path.basename(folderPath));
    if (folderKey.isEmpty) return null;
    for (final exe in exes) {
      if (_squash(_path.basenameWithoutExtension(exe)) == folderKey) {
        return exe;
      }
    }
    return null;
  }

  static String _squash(String text) =>
      text.toLowerCase().replaceAll(_notLetterOrDigit, '');

  Future<bool> _anyInLibrary(List<String> exes) async {
    for (final exe in exes) {
      if (await _repository.findGameByExe(exe) != null) return true;
    }
    return false;
  }
}
