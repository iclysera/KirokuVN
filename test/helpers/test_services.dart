import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:kirokuvn/app_services.dart';
import 'package:kirokuvn/core/covers/cover_store.dart';
import 'package:kirokuvn/core/database/app_database.dart';
import 'package:kirokuvn/core/launcher/game_launcher.dart';
import 'package:kirokuvn/core/launcher/play_tracker.dart';
import 'package:kirokuvn/core/library/library_scanner.dart';
import 'package:kirokuvn/core/repositories/library_repository.dart';
import 'package:kirokuvn/core/system/external_links.dart';
import 'package:kirokuvn/core/system/folder_scanner.dart';
import 'package:kirokuvn/core/system/game_file_picker.dart';
import 'package:kirokuvn/core/vndb/vndb_client.dart';

import 'fake_app_storage.dart';
import 'fake_file_picker.dart';
import 'fake_folder_scanner.dart';
import 'fakes.dart';

/// [AppServices] for UI tests. VNDB is offline unless [vndb] is given;
/// covers are never reachable.
AppServices testServices({
  required AppDatabase db,
  Future<http.Response> Function(http.Request)? vndb,
  GameFilePicker? filePicker,
  GameLauncher? launcher,
  ExternalLinks? links,
  FolderScanner? folderScanner,
}) {
  final offline = MockClient((_) async => throw http.ClientException('x'));
  final repository = LibraryRepository(
    database: db,
    vndb: VndbClient(client: vndb == null ? offline : MockClient(vndb)),
    covers: CoverStore(storage: FakeAppStorage(), client: offline),
  );
  return AppServices(
    repository: repository,
    filePicker: filePicker ?? FakeFilePicker(),
    tracker: PlayTracker(
      launcher: launcher ?? FakeGameLauncher(),
      repository: repository,
    ),
    scanner: LibraryScanner(
      scanner: folderScanner ?? FakeFolderScanner(),
      repository: repository,
    ),
    links: links ?? FakeExternalLinks(),
  );
}
