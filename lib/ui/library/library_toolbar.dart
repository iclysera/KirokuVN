import 'package:kirokuvn/core/library/library_query.dart';
import 'package:kirokuvn/core/models/play_status.dart';
import 'package:kirokuvn/ui/game_detail/game_info_format.dart';
import 'package:material_ui/material_ui.dart';

/// Search box, sort options and filter chips above the library grid.
class LibraryToolbar extends StatelessWidget {
  const LibraryToolbar({
    super.key,
    required this.controller,
    required this.query,
    required this.onChanged,
  });

  final TextEditingController controller;
  final LibraryQuery query;
  final ValueChanged<LibraryQuery> onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: Wrap(
        spacing: 16,
        runSpacing: 12,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          SizedBox(
            width: 320,
            child: TextField(
              controller: controller,
              onChanged: (text) => onChanged(query.copyWith(search: text)),
              decoration: InputDecoration(
                hintText: 'Search your library',
                isDense: true,
                border: const OutlineInputBorder(),
                prefixIcon: const Icon(Icons.search),
                suffixIcon: query.search.isEmpty
                    ? null
                    : IconButton(
                        tooltip: 'Clear search',
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          controller.clear();
                          onChanged(query.copyWith(search: ''));
                        },
                      ),
              ),
            ),
          ),
          Wrap(
            spacing: 4,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              SegmentedButton<LibrarySort>(
                showSelectedIcon: false,
                segments: const [
                  ButtonSegment(value: LibrarySort.title, label: Text('Title')),
                  ButtonSegment(
                    value: LibrarySort.dateAdded,
                    label: Text('Added'),
                  ),
                  ButtonSegment(
                    value: LibrarySort.releaseDate,
                    label: Text('Released'),
                  ),
                  ButtonSegment(
                    value: LibrarySort.lastPlayed,
                    label: Text('Played'),
                  ),
                ],
                selected: {query.sort},
                onSelectionChanged: (selection) =>
                    onChanged(query.withSort(selection.first)),
              ),
              IconButton(
                tooltip: query.ascending ? 'Ascending' : 'Descending',
                icon: Icon(
                  query.ascending ? Icons.arrow_upward : Icons.arrow_downward,
                ),
                onPressed: () =>
                    onChanged(query.copyWith(ascending: !query.ascending)),
              ),
            ],
          ),
          Wrap(
            spacing: 8,
            children: [
              for (final (filter, label) in const [
                (LinkFilter.all, 'All'),
                (LinkFilter.linked, 'Linked'),
                (LinkFilter.unlinked, 'Not linked'),
              ])
                ChoiceChip(
                  label: Text(label),
                  selected: query.link == filter,
                  onSelected: (_) => onChanged(query.copyWith(link: filter)),
                ),
            ],
          ),
          DropdownButton<PlayStatus?>(
            value: query.status,
            items: [
              const DropdownMenuItem<PlayStatus?>(
                value: null,
                child: Text('Any status'),
              ),
              for (final s in PlayStatus.values)
                DropdownMenuItem<PlayStatus?>(
                  value: s,
                  child: Text(playStatusLabel(s)),
                ),
            ],
            onChanged: (s) =>
                onChanged(query.copyWith(status: s, clearStatus: s == null)),
          ),
        ],
      ),
    );
  }
}
