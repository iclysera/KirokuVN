import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kirokuvn/app.dart';
import 'package:kirokuvn/app_services.dart';
import 'package:kirokuvn/core/database/app_database.dart';
import 'package:kirokuvn/core/system/folder_scanner.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as p;

import '../../helpers/fake_file_picker.dart';
import '../../helpers/fake_folder_scanner.dart';
import '../../helpers/test_services.dart';

ScannedFolder _folder(String name, List<String> exes) {
  final folder = p.join('VN', name);
  return ScannedFolder(folder, [for (final e in exes) p.join(folder, e)]);
}

void main() {
  late AppDatabase db;
  late FakeFolderScanner scanner;
  late AppServices services;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    scanner = FakeFolderScanner();
    services = testServices(
      db: db,
      folderScanner: scanner,
      filePicker: FakeFilePicker(folderPath: 'VN'),
    );
  });

  tearDown(() => db.close());

  Future<void> pumpLibrary(WidgetTester tester) async {
    tester.view.physicalSize = const Size(1000, 1600);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(KirokuApp(services: services));
    await tester.pumpAndSettle();
  }

  Future<void> removeApp(WidgetTester tester) async {
    // Cancel the database stream before the test ends.
    await tester.pumpWidget(const SizedBox());
    await tester.pump(Duration.zero);
  }

  /// From the empty library: open the scan page and choose the folder.
  Future<void> scan(WidgetTester tester) async {
    await tester.tap(find.text('Add games from a folder'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Choose folder'));
    await tester.pumpAndSettle();
  }

  testWidgets('adds the checked games without linking them', (tester) async {
    scanner.folders = [
      _folder('Alpha', ['alpha.exe']),
      _folder('Beta', ['beta.exe']),
    ];
    await pumpLibrary(tester);

    await scan(tester);
    expect(find.text('Add 2 games'), findsOneWidget);
    await tester.tap(find.text('Add 2 games'));
    await tester.pumpAndSettle();

    expect(find.textContaining('Added 2 games'), findsOneWidget);
    expect(find.text('Alpha'), findsOneWidget);
    expect(find.text('Beta'), findsOneWidget);
    expect(scanner.scanned, ['VN']);
    await removeApp(tester);
  });

  testWidgets('a folder with several exes needs a choice first', (
    tester,
  ) async {
    scanner.folders = [
      _folder('Gamma', ['g1.exe', 'g2.exe']),
    ];
    await pumpLibrary(tester);

    await scan(tester);
    final before = tester.widget<FilledButton>(
      find.ancestor(
        of: find.text('Add games'),
        matching: find.bySubtype<FilledButton>(),
      ),
    );
    expect(before.onPressed, isNull);

    await tester.tap(find.text('Choose the .exe'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('g2.exe'));
    await tester.pumpAndSettle();

    expect(find.text('Add 1 game'), findsOneWidget);
    await removeApp(tester);
  });

  testWidgets('a game already in the library cannot be added again', (
    tester,
  ) async {
    await tester.runAsync(
      () => services.repository.addGame(
        title: 'First copy',
        exePath: p.join('VN', 'Alpha', 'alpha.exe'),
        folderPath: p.join('VN', 'Alpha'),
      ),
    );
    scanner.folders = [
      _folder('Alpha', ['alpha.exe']),
      _folder('Beta', ['beta.exe']),
    ];
    await pumpLibrary(tester);

    await tester.tap(find.byTooltip('Add games from a folder'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Choose folder'));
    await tester.pumpAndSettle();

    expect(find.text('Already in your library'), findsOneWidget);
    expect(find.text('Add 1 game'), findsOneWidget);
    await removeApp(tester);
  });

  testWidgets('shows a message when the folder cannot be read', (tester) async {
    scanner.error = const FolderScanException('The folder does not exist.');
    await pumpLibrary(tester);

    await scan(tester);

    expect(find.text('The folder does not exist.'), findsOneWidget);
    await removeApp(tester);
  });

  testWidgets('says so when no game folders are found', (tester) async {
    await pumpLibrary(tester);

    await scan(tester);

    expect(find.textContaining('No game folders found'), findsOneWidget);
    await removeApp(tester);
  });
}
