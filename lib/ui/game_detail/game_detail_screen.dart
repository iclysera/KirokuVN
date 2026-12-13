import 'package:kirokuvn/app_services.dart';
import 'package:kirokuvn/core/launcher/game_launcher.dart';
import 'package:kirokuvn/core/models/game.dart';
import 'package:kirokuvn/core/models/library_entry.dart';
import 'package:kirokuvn/core/models/vn_metadata.dart';
import 'package:kirokuvn/core/vndb/vndb_exception.dart';
import 'package:kirokuvn/core/vndb/vndb_links.dart';
import 'package:kirokuvn/ui/game_detail/game_info_format.dart';
import 'package:kirokuvn/ui/widgets/cover_image.dart';
import 'package:kirokuvn/ui/widgets/vndb_rich_text.dart';
import 'package:material_ui/material_ui.dart';
import 'package:kirokuvn/ui/edit_game/edit_game_screen.dart';
import 'package:kirokuvn/core/models/play_status.dart';
import 'package:path/path.dart' as p;

/// Details of one game (docs/USER_FLOW.md, section 2.4).
class GameDetailScreen extends StatefulWidget {
  const GameDetailScreen({
    super.key,
    required this.services,
    required this.gameId,
  });

  final AppServices services;
  final int gameId;

  @override
  State<GameDetailScreen> createState() => _GameDetailScreenState();
}

class _GameDetailScreenState extends State<GameDetailScreen> {
  late final Stream<LibraryEntry?> _entry = widget.services.repository
      .watchEntry(widget.gameId);

  bool _syncing = false;

  /// True once this page is leaving, so it is only popped once.
  bool _closing = false;

  // The cover is resolved once per change, not on every rebuild.
  Future<String?>? _coverFuture;
  String? _coverKey;

  Future<String?>? _coverFor(VnMetadata? meta) {
    if (meta == null) return null;
    final key = '${meta.coverFile}|${meta.coverUrl}';
    if (key != _coverKey) {
      _coverKey = key;
      _coverFuture = widget.services.repository.resolveCover(meta);
    }
    return _coverFuture;
  }

  void _snack(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _play(Game game) async {
    try {
      await widget.services.tracker.play(game);
    } on GameLaunchException catch (e) {
      if (!mounted) return;
      switch (e.failure) {
        case LaunchFailure.exeNotFound:
        case LaunchFailure.folderNotFound:
          await _offerToLocate(game, e.failure);
        case LaunchFailure.startFailed:
          _snack(launchFailureMessage(e.failure));
      }
    }
  }

  /// A missing file or folder is fixed by choosing the .exe again.
  Future<void> _offerToLocate(Game game, LaunchFailure failure) async {
    final fileMissing = failure == LaunchFailure.exeNotFound;
    final locate = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          fileMissing ? 'Game file not found' : 'Game folder not found',
        ),
        content: Text(
          '${launchFailureMessage(failure)}\n\n'
          '${fileMissing ? game.exePath : game.folderPath}',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Locate file'),
          ),
        ],
      ),
    );
    if (locate == true && mounted) await _locate(game);
  }

  Future<void> _locate(Game game) async {
    final path = await widget.services.filePicker.pickExecutable();
    if (path == null || !mounted) return;
    await widget.services.repository.updateGame(
      game.copyWith(exePath: path, folderPath: p.dirname(path)),
    );
    if (mounted) _snack('Game file updated.');
  }

  Future<void> _openUrl(Uri url) async {
    final opened = await widget.services.links.open(url);
    if (!opened && mounted) _snack('Could not open the browser.');
  }

  Future<void> _resync(String vndbId) async {
    setState(() => _syncing = true);
    try {
      await widget.services.repository.syncMetadata(vndbId);
      if (mounted) _snack('Metadata updated.');
    } on VndbException catch (e) {
      if (mounted) _snack(e.message);
    } finally {
      if (mounted) setState(() => _syncing = false);
    }
  }

  Future<void> _remove(Game game) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Remove from library?'),
        content: Text(
          '"${game.title}" will be removed from KirokuVN. '
          'The game files on your computer are not deleted.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Remove'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    _closing = true;
    await widget.services.repository.removeGame(game.id);
    if (mounted) Navigator.of(context).pop();
  }

  void _edit(LibraryEntry entry) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => EditGameScreen(services: widget.services, entry: entry),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<LibraryEntry?>(
      stream: _entry,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return _page(const Center(child: Text('Could not load this game.')));
        }
        if (snapshot.connectionState == ConnectionState.waiting) {
          return _page(const Center(child: CircularProgressIndicator()));
        }
        final entry = snapshot.data;
        if (entry == null) {
          // The entry disappeared (for example removed elsewhere).
          if (!_closing) {
            _closing = true;
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (mounted) Navigator.of(context).pop();
            });
          }
          return _page(const SizedBox.shrink());
        }
        return _page(_content(context, entry));
      },
    );
  }

  Widget _page(Widget body) {
    return Scaffold(
      appBar: AppBar(title: const Text('Game details')),
      body: body,
    );
  }

  Widget _content(BuildContext context, LibraryEntry entry) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final game = entry.game;
    final meta = entry.metadata;
    final vndbId = game.vndbId;
    final length = meta == null ? null : lengthText(meta);
    final description = meta?.description?.trim();

    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 960),
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 220,
                  child: AspectRatio(
                    aspectRatio: 0.7,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: CoverImage(
                        future: _coverFor(meta),
                        cacheWidth: 600,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 24),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(entry.displayTitle, style: textTheme.headlineMedium),
                      if (meta?.altTitle != null &&
                          meta!.altTitle != meta.title)
                        Text(
                          meta.altTitle!,
                          style: textTheme.titleMedium?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      const SizedBox(height: 16),
                      if (meta != null && meta.developers.isNotEmpty)
                        _InfoRow('Developer', meta.developers.join(', ')),
                      if (meta?.released != null)
                        _InfoRow('Released', meta!.released!),
                      if (length != null) _InfoRow('Length', length),
                      _InfoRow('Played', playTimeText(game.playSeconds)),
                      if (game.lastPlayedAt != null)
                        _InfoRow('Last played', dateText(game.lastPlayedAt!)),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Status: ',
                            style: TextStyle(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                          DropdownButton<PlayStatus>(
                            value: game.status,
                            items: [
                              for (final s in PlayStatus.values)
                                DropdownMenuItem(
                                  value: s,
                                  child: Text(playStatusLabel(s)),
                                ),
                            ],
                            onChanged: (s) {
                              if (s != null) {
                                widget.services.repository.setStatus(
                                  game.id,
                                  s,
                                );
                              }
                            },
                          ),
                        ],
                      ),
                      if (vndbId == null)
                        const Text('Not linked to VNDB. Use Edit to link it.')
                      else if (meta == null)
                        const Text('Metadata has not been synced yet.'),
                      const SizedBox(height: 24),
                      Wrap(
                        spacing: 12,
                        runSpacing: 12,
                        children: [
                          FilledButton.icon(
                            onPressed: () => _play(game),
                            icon: const Icon(Icons.play_arrow),
                            label: const Text('Play'),
                          ),
                          if (vndbId != null) ...[
                            OutlinedButton.icon(
                              onPressed: () => _openUrl(VndbLinks.page(vndbId)),
                              icon: const Icon(Icons.open_in_new),
                              label: const Text('Open on VNDB'),
                            ),
                            OutlinedButton.icon(
                              onPressed: _syncing
                                  ? null
                                  : () => _resync(vndbId),
                              icon: const Icon(Icons.sync),
                              label: Text(
                                _syncing
                                    ? 'Syncing...'
                                    : meta == null
                                    ? 'Sync now'
                                    : 'Re-sync',
                              ),
                            ),
                          ],
                          OutlinedButton.icon(
                            onPressed: () => _edit(entry),
                            icon: const Icon(Icons.edit_outlined),
                            label: const Text('Edit'),
                          ),
                          TextButton.icon(
                            onPressed: () => _remove(game),
                            icon: const Icon(Icons.delete_outline),
                            label: const Text('Remove from library'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            if (description != null && description.isNotEmpty) ...[
              const SizedBox(height: 32),
              Text('Synopsis', style: textTheme.titleMedium),
              const SizedBox(height: 8),
              VndbRichText(description, onOpenLink: _openUrl),
            ],
            const SizedBox(height: 32),
            Text(
              'Game file: ${game.exePath}',
              style: textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow(this.label, this.value);

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Text.rich(
        TextSpan(
          children: [
            TextSpan(
              text: '$label: ',
              style: TextStyle(color: scheme.onSurfaceVariant),
            ),
            TextSpan(text: value),
          ],
        ),
      ),
    );
  }
}
