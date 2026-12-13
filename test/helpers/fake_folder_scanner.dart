import 'package:kirokuvn/core/system/folder_scanner.dart';

/// [FolderScanner] that returns fixed folders, or throws [error].
class FakeFolderScanner implements FolderScanner {
  FakeFolderScanner([this.folders = const []]);

  List<ScannedFolder> folders;
  FolderScanException? error;
  final scanned = <String>[];

  @override
  Future<List<ScannedFolder>> scan(String parentFolder) async {
    scanned.add(parentFolder);
    final failure = error;
    if (failure != null) throw failure;
    return folders;
  }
}
