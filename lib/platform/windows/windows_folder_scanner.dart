import 'dart:io';

import 'package:kirokuvn/core/system/folder_scanner.dart';

/// Scans a folder on disk: one level of subfolders, and the `.exe` files
/// directly inside each of them.
class WindowsFolderScanner implements FolderScanner {
  @override
  Future<List<ScannedFolder>> scan(String parentFolder) async {
    final parent = Directory(parentFolder);
    if (!await parent.exists()) {
      throw const FolderScanException('The folder does not exist.');
    }

    final found = <ScannedFolder>[];
    try {
      await for (final entity in parent.list(followLinks: false)) {
        if (entity is! Directory) continue;
        final exes = await _exesIn(entity);
        if (exes.isNotEmpty) found.add(ScannedFolder(entity.path, exes));
      }
    } on FileSystemException catch (e) {
      throw FolderScanException('Could not read the folder: ${e.message}');
    }
    return found;
  }

  Future<List<String>> _exesIn(Directory folder) async {
    final exes = <String>[];
    try {
      await for (final entity in folder.list(followLinks: false)) {
        if (entity is File && entity.path.toLowerCase().endsWith('.exe')) {
          exes.add(entity.path);
        }
      }
    } on FileSystemException {
      // A folder we may not read is skipped, not an error.
    }
    return exes;
  }
}
