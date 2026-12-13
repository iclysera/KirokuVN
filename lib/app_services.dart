import 'package:kirokuvn/core/repositories/library_repository.dart';
import 'package:kirokuvn/core/system/external_links.dart';
import 'package:kirokuvn/core/system/game_file_picker.dart';
import 'package:kirokuvn/core/launcher/play_tracker.dart';

/// Everything the UI needs from `core` and `platform`. Created once in
/// main.dart and passed down.
class AppServices {
  const AppServices({
    required this.repository,
    required this.filePicker,
    required this.tracker,
    required this.links,
  });

  final LibraryRepository repository;
  final GameFilePicker filePicker;
  final PlayTracker tracker;
  final ExternalLinks links;
}
