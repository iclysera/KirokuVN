import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kirokuvn/core/covers/cover_store.dart';
import 'package:kirokuvn/core/database/app_database.dart';
import 'package:kirokuvn/core/library/library_scanner.dart';
import 'package:kirokuvn/core/repositories/library_repository.dart';
import 'package:kirokuvn/core/system/folder_scanner.dart';
import 'package:kirokuvn/core/vndb/vndb_client.dart';
import 'package:path/path.dart' as p;

import '../../helpers/fake_app_storage.dart';
import '../../helpers/fake_folder_scanner.dart';

void main() {
  final windows = p.Context(style: p.Style.windows);
  late AppDatabase db;
  late LibraryRepository repo;
  late FakeFolderScanner fake;
  late LibraryScanner scanner;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    repo = LibraryRepository(
      database: db,
      vndb: VndbClient(),
      covers: CoverStore(storage: FakeAppStorage()),
      pathContext: windows,
    );
    fake = FakeFolderScanner();
    scanner = LibraryScanner(
      scanner: fake,
      repository: repo,
      pathContext: windows,
    );
  });

  tearDown(() => db.close());

  test(
    'a folder with one exe becomes a candidate named like the folder',
    () async {
      fake.folders = const [
        ScannedFolder(r'C:\VN\Ever17_the_out', [
          r'C:\VN\Ever17_the_out\start.exe',
        ]),
      ];

      final result = await scanner.scan(r'C:\VN');

      expect(result.single.title, 'Ever17 the out');
      expect(result.single.suggestedExe, r'C:\VN\Ever17_the_out\start.exe');
      expect(result.single.alreadyInLibrary, isFalse);
    },
  );

  test('installers and helpers are ignored', () async {
    fake.folders = const [
      ScannedFolder(r'C:\VN\Ever17', [
        r'C:\VN\Ever17\unins000.exe',
        r'C:\VN\Ever17\ever17.exe',
      ]),
      ScannedFolder(r'C:\VN\OnlyJunk', [r'C:\VN\OnlyJunk\vcredist_x86.exe']),
    ];

    final result = await scanner.scan(r'C:\VN');

    expect(result, hasLength(1));
    expect(result.single.exePaths, [r'C:\VN\Ever17\ever17.exe']);
  });

  test(
    'with several exes, the one named like the folder is suggested',
    () async {
      fake.folders = const [
        ScannedFolder(r'C:\VN\Ever17', [
          r'C:\VN\Ever17\config.exe',
          r'C:\VN\Ever17\EVER17.exe',
        ]),
        ScannedFolder(r'C:\VN\Other', [
          r'C:\VN\Other\a.exe',
          r'C:\VN\Other\b.exe',
        ]),
      ];

      final result = await scanner.scan(r'C:\VN');

      expect(result[0].suggestedExe, r'C:\VN\Ever17\EVER17.exe');
      expect(result[1].title, 'Other');
      expect(result[1].suggestedExe, isNull); // the user must choose
    },
  );

  test('games already in the library are marked', () async {
    await repo.addGame(
      title: 'Ever17',
      exePath: r'C:\VN\Ever17\ever17.exe',
      folderPath: r'C:\VN\Ever17',
    );
    fake.folders = const [
      ScannedFolder(r'C:\VN\Ever17', [r'c:/vn/EVER17/ever17.exe']),
      ScannedFolder(r'C:\VN\New', [r'C:\VN\New\new.exe']),
    ];

    final result = await scanner.scan(r'C:\VN');

    expect(result.map((c) => c.alreadyInLibrary), [true, false]);
  });

  test('candidates are sorted by title', () async {
    fake.folders = const [
      ScannedFolder(r'C:\VN\beta', [r'C:\VN\beta\b.exe']),
      ScannedFolder(r'C:\VN\Alpha', [r'C:\VN\Alpha\a.exe']),
    ];

    final result = await scanner.scan(r'C:\VN');

    expect(result.map((c) => c.title), ['Alpha', 'beta']);
  });

  test('addAll adds the picked games without a VNDB link', () async {
    fake.folders = const [
      ScannedFolder(r'C:\VN\Alpha', [r'C:\VN\Alpha\a.exe']),
    ];
    final candidate = (await scanner.scan(r'C:\VN')).single;

    final result = await scanner.addAll([
      ScanPick(candidate, r'C:\VN\Alpha\a.exe'),
    ]);

    expect(result.added, 1);
    expect(result.failed, 0);
    final game = (await db.getGames()).single;
    expect(game.title, 'Alpha');
    expect(game.folderPath, r'C:\VN\Alpha');
    expect(game.vndbId, isNull);
  });
}
