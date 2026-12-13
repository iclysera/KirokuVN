import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:kirokuvn/core/system/folder_scanner.dart';
import 'package:kirokuvn/platform/windows/windows_folder_scanner.dart';
import 'package:path/path.dart' as p;

void main() {
  late Directory root;

  setUp(() async {
    root = await Directory.systemTemp.createTemp('kirokuvn_scan');
  });

  tearDown(() => root.delete(recursive: true));

  Future<void> touch(String relative) async {
    final file = File(p.join(root.path, relative));
    await file.parent.create(recursive: true);
    await file.writeAsString('x');
  }

  test('lists subfolders with the exe files directly inside them', () async {
    await touch(p.join('GameA', 'a.exe'));
    await touch(p.join('GameA', 'readme.txt'));
    await touch(p.join('GameB', 'notes.txt'));
    await touch(p.join('GameC', 'c1.exe'));
    await touch(p.join('GameC', 'C2.EXE'));
    await touch(p.join('GameD', 'sub', 'deep.exe'));
    await touch('loose.exe');

    final found = await WindowsFolderScanner().scan(root.path);
    found.sort((a, b) => a.folderPath.compareTo(b.folderPath));

    expect(found.map((f) => p.basename(f.folderPath)), ['GameA', 'GameC']);
    expect(found.first.exePaths.map(p.basename), ['a.exe']);
    expect(found.last.exePaths.map(p.basename).toSet(), {'c1.exe', 'C2.EXE'});
  });

  test('an empty folder gives an empty list', () async {
    expect(await WindowsFolderScanner().scan(root.path), isEmpty);
  });

  test('a missing folder is reported', () async {
    await expectLater(
      WindowsFolderScanner().scan(p.join(root.path, 'nope')),
      throwsA(isA<FolderScanException>()),
    );
  });
}
