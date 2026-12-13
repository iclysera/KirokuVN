import 'dart:convert';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:kirokuvn/app.dart';
import 'package:kirokuvn/app_services.dart';
import 'package:kirokuvn/core/database/app_database.dart';
import 'package:kirokuvn/core/launcher/game_launcher.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as p;

import '../../helpers/fake_file_picker.dart';
import '../../helpers/fakes.dart';
import '../../helpers/test_services.dart';

http.Response _json(Object body) =>
    http.Response.bytes(utf8.encode(jsonEncode(body)), 200);

final _metadata = {
  'results': [
    {
      'id': 'v17',
      'title': 'Ever17',
      'alttitle': 'エバーセブンティーン',
      'released': '2002-08-29',
      'description': 'A story. [url=https://vndb.org/v17]link[/url]',
      'length_minutes': 1800,
      'length_votes': 120,
      'image': null,
      'developers': [
        {'name': 'KID'},
      ],
    },
  ],
};

void main() {
  late AppDatabase db;
  late FakeGameLauncher launcher;
  late FakeExternalLinks links;
  late AppServices services;
  late FakeFilePicker picker;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    launcher = FakeGameLauncher();
    links = FakeExternalLinks();
    picker = FakeFilePicker();
    services = testServices(
      db: db,
      vndb: (_) async => _json(_metadata),
      launcher: launcher,
      links: links,
      filePicker: picker,
    );
  });

  tearDown(() => db.close());

  /// Adds a game, opens the app and taps the game's card.
  Future<void> openDetail(
    WidgetTester tester, {
    required String title,
    String? vndbId,
  }) async {
    tester.view.physicalSize = const Size(1000, 1600);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.runAsync(
      () => services.repository.addGame(
        title: title,
        exePath: 'a.exe',
        folderPath: '.',
        vndbId: vndbId,
      ),
    );
    await tester.pumpWidget(KirokuApp(services: services));
    await tester.pumpAndSettle();
    await tester.tap(find.text(title));
    await tester.pumpAndSettle();
  }

  Future<void> removeApp(WidgetTester tester) async {
    // Cancel the database streams before the test ends.
    await tester.pumpWidget(const SizedBox());
    await tester.pump(Duration.zero);
  }

  testWidgets('shows the synced metadata and the synopsis', (tester) async {
    await openDetail(tester, title: 'Ever17', vndbId: 'v17');

    expect(find.text('Ever17'), findsOneWidget);
    expect(find.textContaining('KID'), findsOneWidget);
    expect(find.textContaining('2002-08-29'), findsOneWidget);
    expect(find.textContaining('30 hours (120 votes)'), findsOneWidget);
    expect(find.textContaining('A story. link'), findsOneWidget);
    expect(find.text('Open on VNDB'), findsOneWidget);
    await removeApp(tester);
  });

  testWidgets('Play launches the game', (tester) async {
    await openDetail(tester, title: 'Ever17', vndbId: 'v17');

    await tester.tap(find.text('Play'));
    await tester.pumpAndSettle();

    expect(launcher.launched.single.exePath, 'a.exe');
    await removeApp(tester);
  });

  testWidgets('a failed launch shows a message instead of crashing', (
    tester,
  ) async {
    launcher.error = const GameLaunchException(
      LaunchFailure.exeNotFound,
      'missing',
    );
    await openDetail(tester, title: 'Ever17', vndbId: 'v17');

    await tester.tap(find.text('Play'));
    await tester.pumpAndSettle();

    expect(find.textContaining('could not be found'), findsOneWidget);
    await removeApp(tester);
  });

  testWidgets('Open on VNDB opens the game page', (tester) async {
    await openDetail(tester, title: 'Ever17', vndbId: 'v17');

    await tester.tap(find.text('Open on VNDB'));
    await tester.pumpAndSettle();

    expect(links.opened.single, Uri.parse('https://vndb.org/v17'));
    await removeApp(tester);
  });

  testWidgets('an unlinked game has no VNDB actions', (tester) async {
    await openDetail(tester, title: 'Plain Game');

    expect(find.textContaining('Not linked to VNDB'), findsOneWidget);
    expect(find.text('Open on VNDB'), findsNothing);
    expect(find.text('Re-sync'), findsNothing);
    expect(find.text('Play'), findsOneWidget);
    await removeApp(tester);
  });

  testWidgets('removing asks first, then returns to the library', (
    tester,
  ) async {
    await openDetail(tester, title: 'Ever17', vndbId: 'v17');

    await tester.tap(find.text('Remove from library'));
    await tester.pumpAndSettle();
    expect(find.text('Remove from library?'), findsOneWidget);

    await tester.tap(find.text('Remove'));
    await tester.pumpAndSettle();

    expect(find.text('Your library is empty'), findsOneWidget);
    await removeApp(tester);
  });
  testWidgets('a missing game file can be located again', (tester) async {
    launcher.error = const GameLaunchException(
      LaunchFailure.exeNotFound,
      'missing',
    );
    picker.exePath = p.join('New', 'place', 'game.exe');
    await openDetail(tester, title: 'Ever17', vndbId: 'v17');

    await tester.tap(find.text('Play'));
    await tester.pumpAndSettle();
    expect(find.text('Game file not found'), findsOneWidget);

    await tester.tap(find.text('Locate file'));
    await tester.pumpAndSettle();

    expect(find.text('Game file updated.'), findsOneWidget);
    expect(
      find.textContaining(p.join('New', 'place', 'game.exe')),
      findsOneWidget,
    );
    await removeApp(tester);
  });

  testWidgets('cancelling the locate dialog changes nothing', (tester) async {
    launcher.error = const GameLaunchException(
      LaunchFailure.exeNotFound,
      'missing',
    );
    await openDetail(tester, title: 'Ever17', vndbId: 'v17');

    await tester.tap(find.text('Play'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();

    expect(find.text('Game file not found'), findsNothing);
    expect(find.text('Game file: a.exe'), findsOneWidget);
    await removeApp(tester);
  });

  testWidgets('a game that fails to start gets a message, not a locate offer', (
    tester,
  ) async {
    launcher.error = const GameLaunchException(
      LaunchFailure.startFailed,
      'denied',
    );
    await openDetail(tester, title: 'Ever17', vndbId: 'v17');

    await tester.tap(find.text('Play'));
    await tester.pumpAndSettle();

    expect(find.textContaining('could not be started'), findsOneWidget);
    expect(find.text('Locate file'), findsNothing);
    await removeApp(tester);
  });

  testWidgets('Play moves a not started game to Playing', (tester) async {
    await openDetail(tester, title: 'Ever17', vndbId: 'v17');
    expect(find.text('Not started'), findsOneWidget);

    await tester.tap(find.text('Play'));
    await tester.pumpAndSettle();

    expect(find.text('Playing'), findsOneWidget);
    await removeApp(tester);
  });
}
