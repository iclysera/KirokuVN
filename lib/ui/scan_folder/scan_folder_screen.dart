import 'package:kirokuvn/app_services.dart';
import 'package:kirokuvn/core/library/library_scanner.dart';
import 'package:kirokuvn/core/system/folder_scanner.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as p;

/// Adds many games at once from one parent folder
/// (docs/USER_FLOW.md, section 2.6).
class ScanFolderScreen extends StatefulWidget {
  const ScanFolderScreen({super.key, required this.services});

  final AppServices services;

  @override
  State<ScanFolderScreen> createState() => _ScanFolderScreenState();
}

class _ScanFolderScreenState extends State<ScanFolderScreen> {
  String? _parent;
  List<ScanCandidate>? _candidates; // null = nothing scanned yet
  String? _error;
  bool _scanning = false;
  bool _adding = false;

  /// Folder path -> the `.exe` chosen for it (null = not chosen yet).
  final _exe = <String, String?>{};

  /// Folder paths of the games that will be added.
  final _checked = <String>{};

  List<ScanPick> get _picks => [
    for (final c in _candidates ?? const <ScanCandidate>[])
      if (_checked.contains(c.folderPath) && _exe[c.folderPath] != null)
        ScanPick(c, _exe[c.folderPath]!),
  ];

  Future<void> _chooseFolder() async {
    final path = await widget.services.filePicker.pickFolder();
    if (path == null || !mounted) return;

    setState(() {
      _parent = path;
      _scanning = true;
      _error = null;
      _candidates = null;
    });
    try {
      final found = await widget.services.scanner.scan(path);
      if (!mounted) return;
      setState(() {
        _candidates = found;
        _exe
          ..clear()
          ..addAll({for (final c in found) c.folderPath: c.suggestedExe});
        _checked
          ..clear()
          ..addAll([
            for (final c in found)
              if (!c.alreadyInLibrary && c.suggestedExe != null) c.folderPath,
          ]);
        _scanning = false;
      });
    } on FolderScanException catch (e) {
      if (!mounted) return;
      setState(() {
        _error = e.message;
        _scanning = false;
      });
    }
  }

  void _selectAll() {
    setState(() {
      _checked
        ..clear()
        ..addAll([
          for (final c in _candidates ?? const <ScanCandidate>[])
            if (!c.alreadyInLibrary && _exe[c.folderPath] != null) c.folderPath,
        ]);
    });
  }

  void _selectNone() => setState(_checked.clear);

  Future<void> _add() async {
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    setState(() => _adding = true);

    final result = await widget.services.scanner.addAll(_picks);

    final added = result.added;
    var text =
        'Added $added ${added == 1 ? 'game' : 'games'}. '
        "Link them to VNDB from each game's Edit page.";
    if (result.failed > 0) text += ' ${result.failed} could not be saved.';
    messenger.showSnackBar(SnackBar(content: Text(text)));
    navigator.pop();
  }

  @override
  Widget build(BuildContext context) {
    final candidates = _candidates;
    final count = _picks.length;
    final label = count == 0
        ? 'Add games'
        : count == 1
        ? 'Add 1 game'
        : 'Add $count games';

    return Scaffold(
      appBar: AppBar(title: const Text('Add games from a folder')),
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 960),
          child: _body(),
        ),
      ),
      bottomNavigationBar: candidates == null || candidates.isEmpty
          ? null
          : SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Align(
                  alignment: Alignment.centerRight,
                  heightFactor: 1,
                  child: FilledButton.icon(
                    onPressed: count > 0 && !_adding ? _add : null,
                    icon: const Icon(Icons.add),
                    label: Text(label),
                  ),
                ),
              ),
            ),
    );
  }

  Widget _body() {
    if (_scanning) return const Center(child: CircularProgressIndicator());

    final error = _error;
    if (error != null) {
      return _Message(text: error, onChoose: _chooseFolder);
    }

    final candidates = _candidates;
    if (candidates == null) {
      return _Message(
        text:
            'Choose the folder that contains one folder per game, for '
            'example D:\\VN. Games are added without a VNDB link; you can '
            'link them later with Edit.',
        onChoose: _chooseFolder,
      );
    }
    if (candidates.isEmpty) {
      return _Message(
        text:
            'No game folders found in $_parent. Choose a folder that '
            'contains one folder per game.',
        buttonLabel: 'Choose another folder',
        onChoose: _chooseFolder,
      );
    }

    final known = candidates.where((c) => c.alreadyInLibrary).length;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  '$_parent',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
              TextButton(
                onPressed: _chooseFolder,
                child: const Text('Choose another folder'),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  '${candidates.length} game folders found'
                  '${known > 0 ? ', $known already in your library' : ''}.',
                ),
              ),
              TextButton(
                onPressed: _selectAll,
                child: const Text('Select all'),
              ),
              TextButton(
                onPressed: _selectNone,
                child: const Text('Select none'),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView(children: [for (final c in candidates) _tile(c)]),
        ),
      ],
    );
  }

  Widget _tile(ScanCandidate c) {
    final chosen = _exe[c.folderPath];
    final known = c.alreadyInLibrary;

    return ListTile(
      key: ValueKey(c.folderPath),
      enabled: !known,
      leading: Checkbox(
        value: _checked.contains(c.folderPath),
        onChanged: known || chosen == null
            ? null
            : (value) => setState(() {
                if (value ?? false) {
                  _checked.add(c.folderPath);
                } else {
                  _checked.remove(c.folderPath);
                }
              }),
      ),
      title: Text(c.title, maxLines: 2, overflow: TextOverflow.ellipsis),
      subtitle: Text(
        known ? 'Already in your library' : c.folderPath,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: known
          ? null
          : SizedBox(width: 260, child: _exePicker(c, chosen)),
    );
  }

  Widget _exePicker(ScanCandidate c, String? chosen) {
    if (c.exePaths.length == 1) {
      return Text(
        p.basename(c.exePaths.single),
        textAlign: TextAlign.end,
        overflow: TextOverflow.ellipsis,
      );
    }
    return DropdownButton<String>(
      isExpanded: true,
      value: chosen,
      hint: const Text('Choose the .exe'),
      items: [
        for (final exe in c.exePaths)
          DropdownMenuItem(
            value: exe,
            child: Text(p.basename(exe), overflow: TextOverflow.ellipsis),
          ),
      ],
      onChanged: (exe) => setState(() {
        _exe[c.folderPath] = exe;
        if (exe != null) _checked.add(c.folderPath);
      }),
    );
  }
}

class _Message extends StatelessWidget {
  const _Message({
    required this.text,
    required this.onChoose,
    this.buttonLabel = 'Choose folder',
  });

  final String text;
  final String buttonLabel;
  final VoidCallback onChoose;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.folder_open, size: 48),
            const SizedBox(height: 16),
            Text(text, textAlign: TextAlign.center),
            const SizedBox(height: 24),
            FilledButton(onPressed: onChoose, child: Text(buttonLabel)),
          ],
        ),
      ),
    );
  }
}
