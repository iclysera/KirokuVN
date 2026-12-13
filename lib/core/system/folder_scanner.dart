/// A folder found by a scan, with the `.exe` files directly inside it.
class ScannedFolder {
  const ScannedFolder(this.folderPath, this.exePaths);

  final String folderPath;
  final List<String> exePaths;
}

/// Thrown when the chosen folder cannot be scanned.
class FolderScanException implements Exception {
  const FolderScanException(this.message);

  final String message;

  @override
  String toString() => 'FolderScanException: $message';
}

/// Lists the game folders inside a folder. Implementations live in
/// `platform`.
abstract interface class FolderScanner {
  /// Returns every direct subfolder of [parentFolder] that has at least one
  /// `.exe` file directly inside it. Unreadable subfolders are skipped.
  /// Throws [FolderScanException] if [parentFolder] itself cannot be read.
  Future<List<ScannedFolder>> scan(String parentFolder);
}
