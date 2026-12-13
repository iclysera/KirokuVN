import 'package:kirokuvn/core/models/library_entry.dart';
import 'package:kirokuvn/core/models/play_status.dart';

enum LibrarySort { title, dateAdded, releaseDate, lastPlayed }

enum LinkFilter { all, linked, unlinked }

/// What the user asked of the library list: a search text, a sort order and
/// a filter. Pure logic, see docs/USER_FLOW.md section 2.3.
class LibraryQuery {
  const LibraryQuery({
    this.search = '',
    this.sort = LibrarySort.title,
    this.ascending = true,
    this.link = LinkFilter.all,
    this.status,
  });

  final String search;
  final LibrarySort sort;
  final bool ascending;
  final LinkFilter link;

  /// Null means every status.
  final PlayStatus? status;

  /// True when the list is narrowed down by the search or the filter.
  bool get isFiltering =>
      search.trim().isNotEmpty || link != LinkFilter.all || status != null;

  LibraryQuery copyWith({
    String? search,
    LibrarySort? sort,
    bool? ascending,
    LinkFilter? link,
    PlayStatus? status,
    bool clearStatus = false,
  }) {
    return LibraryQuery(
      search: search ?? this.search,
      sort: sort ?? this.sort,
      ascending: ascending ?? this.ascending,
      link: link ?? this.link,
      status: clearStatus ? null : (status ?? this.status),
    );
  }

  /// Switches the sort field and picks its natural direction: A-Z for
  /// titles, newest first for dates.
  LibraryQuery withSort(LibrarySort sort) =>
      copyWith(sort: sort, ascending: sort == LibrarySort.title);

  /// Returns the matching entries in the requested order.
  List<LibraryEntry> apply(List<LibraryEntry> entries) {
    final words = search
        .toLowerCase()
        .split(RegExp(r'\s+'))
        .where((w) => w.isNotEmpty)
        .toList();

    final result = [
      for (final e in entries)
        if (_matchesLink(e) && _matchesSearch(e, words) && _matchesStatus(e)) e,
    ];
    result.sort(_compare);
    return result;
  }

  bool _matchesStatus(LibraryEntry e) =>
      status == null || e.game.status == status;

  bool _matchesLink(LibraryEntry e) {
    final linked = e.game.vndbId != null;
    return switch (link) {
      LinkFilter.all => true,
      LinkFilter.linked => linked,
      LinkFilter.unlinked => !linked,
    };
  }

  bool _matchesSearch(LibraryEntry e, List<String> words) {
    if (words.isEmpty) return true;
    final haystack = [
      e.displayTitle,
      e.game.title,
      e.metadata?.altTitle,
    ].whereType<String>().join('\n').toLowerCase();
    return words.every(haystack.contains);
  }

  int _compare(LibraryEntry a, LibraryEntry b) {
    final direction = ascending ? 1 : -1;

    switch (sort) {
      case LibrarySort.title:
        final c = _titleKey(a).compareTo(_titleKey(b));
        if (c != 0) return c * direction;
      case LibrarySort.dateAdded:
        final c = a.game.addedAt.compareTo(b.game.addedAt);
        if (c != 0) return c * direction;
      case LibrarySort.lastPlayed:
        final la = a.game.lastPlayedAt;
        final lb = b.game.lastPlayedAt;
        if (la == null && lb != null) return 1;
        if (la != null && lb == null) return -1;
        if (la != null && lb != null) {
          final c = la.compareTo(lb);
          if (c != 0) return c * direction;
        }
      case LibrarySort.releaseDate:
        final ka = _releaseKey(a);
        final kb = _releaseKey(b);
        // Unknown dates go last, whatever the direction.
        if (ka == null && kb != null) return 1;
        if (ka != null && kb == null) return -1;
        if (ka != null && kb != null) {
          final c = ka.compareTo(kb);
          if (c != 0) return c * direction;
        }
    }

    // Ties: by title, then by id, so the order never jumps around.
    final byTitle = _titleKey(a).compareTo(_titleKey(b));
    return byTitle != 0 ? byTitle : a.game.id.compareTo(b.game.id);
  }

  static String _titleKey(LibraryEntry e) => e.displayTitle.toLowerCase();

  static final _releasePattern = RegExp(r'^(\d{4})(?:-(\d{2}))?(?:-(\d{2}))?$');

  /// A sortable `YYYY-MM-DD` text: partial dates are padded with zeros and
  /// `TBA` sorts after every real date. Null when unknown.
  static String? _releaseKey(LibraryEntry e) {
    final raw = e.metadata?.released?.trim();
    if (raw == null || raw.isEmpty) return null;
    if (raw.toUpperCase() == 'TBA') return '9999-99-99';
    final m = _releasePattern.firstMatch(raw);
    if (m == null) return null;
    return '${m[1]}-${m[2] ?? '00'}-${m[3] ?? '00'}';
  }
}
