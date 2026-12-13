import 'package:kirokuvn/app_services.dart';
import 'package:kirokuvn/core/library/library_query.dart';
import 'package:kirokuvn/core/models/library_entry.dart';
import 'package:kirokuvn/ui/add_game/add_game_screen.dart';
import 'package:kirokuvn/ui/game_detail/game_detail_screen.dart';
import 'package:kirokuvn/ui/library/library_grid.dart';
import 'package:kirokuvn/ui/library/library_toolbar.dart';
import 'package:kirokuvn/ui/scan_folder/scan_folder_screen.dart';
import 'package:material_ui/material_ui.dart';

/// Main screen: the user's library (docs/USER_FLOW.md, sections 2.1 and 2.3).
class LibraryScreen extends StatefulWidget {
  const LibraryScreen({super.key, required this.services});

  final AppServices services;

  @override
  State<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends State<LibraryScreen> {
  // Subscribed once; creating a new stream on every build would resubscribe.
  late final Stream<List<LibraryEntry>> _entries = widget.services.repository
      .watchLibrary();

  final _searchController = TextEditingController();
  LibraryQuery _query = const LibraryQuery();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openAddGame() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => AddGameScreen(services: widget.services),
      ),
    );
  }

  void _openScanFolder() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ScanFolderScreen(services: widget.services),
      ),
    );
  }

  void _openGame(LibraryEntry entry) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) =>
            GameDetailScreen(services: widget.services, gameId: entry.game.id),
      ),
    );
  }

  /// Removes the search and the filters; the sort order is kept.
  void _clearQuery() {
    _searchController.clear();
    setState(() {
      _query = _query.copyWith(
        search: '',
        link: LinkFilter.all,
        clearStatus: true,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<LibraryEntry>>(
      stream: _entries,
      builder: (context, snapshot) {
        final entries = snapshot.data;
        final hasGames = entries != null && entries.isNotEmpty;

        return Scaffold(
          appBar: AppBar(
            title: const Text('KirokuVN'),
            actions: [
              IconButton(
                tooltip: 'Add games from a folder',
                icon: const Icon(Icons.folder_open),
                onPressed: _openScanFolder,
              ),
            ],
          ),
          body: _body(snapshot, entries),
          floatingActionButton: hasGames
              ? FloatingActionButton.extended(
                  onPressed: _openAddGame,
                  icon: const Icon(Icons.add),
                  label: const Text('Add game'),
                )
              : null,
        );
      },
    );
  }

  Widget _body(
    AsyncSnapshot<List<LibraryEntry>> snapshot,
    List<LibraryEntry>? entries,
  ) {
    if (snapshot.hasError) {
      return const Center(child: Text('Could not load your library.'));
    }
    if (entries == null) {
      return const Center(child: CircularProgressIndicator());
    }
    if (entries.isEmpty) {
      return _EmptyLibrary(
        onAddGame: _openAddGame,
        onScanFolder: _openScanFolder,
      );
    }

    final visible = _query.apply(entries);
    return Column(
      children: [
        LibraryToolbar(
          controller: _searchController,
          query: _query,
          onChanged: (query) => setState(() => _query = query),
        ),
        if (_query.isFiltering)
          Align(
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
              child: Text('${visible.length} of ${entries.length} games'),
            ),
          ),
        Expanded(
          child: visible.isEmpty
              ? _NoMatches(onClear: _clearQuery)
              : LibraryGrid(
                  entries: visible,
                  resolveCover: widget.services.repository.resolveCover,
                  onOpen: _openGame,
                ),
        ),
      ],
    );
  }
}

class _EmptyLibrary extends StatelessWidget {
  const _EmptyLibrary({required this.onAddGame, required this.onScanFolder});

  final VoidCallback onAddGame;
  final VoidCallback onScanFolder;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.collections_bookmark_outlined, size: 64),
          const SizedBox(height: 16),
          Text('Your library is empty', style: textTheme.headlineSmall),
          const SizedBox(height: 8),
          const Text('Add your first game to get started.'),
          const SizedBox(height: 24),
          FilledButton.icon(
            onPressed: onAddGame,
            icon: const Icon(Icons.add),
            label: const Text('Add game'),
          ),
          const SizedBox(height: 8),
          TextButton(
            onPressed: onScanFolder,
            child: const Text('Add games from a folder'),
          ),
        ],
      ),
    );
  }
}

class _NoMatches extends StatelessWidget {
  const _NoMatches({required this.onClear});

  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.search_off, size: 48),
          const SizedBox(height: 12),
          const Text('No games match your search'),
          const SizedBox(height: 12),
          TextButton(
            onPressed: onClear,
            child: const Text('Clear search and filters'),
          ),
        ],
      ),
    );
  }
}
