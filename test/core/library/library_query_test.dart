import 'package:flutter_test/flutter_test.dart';
import 'package:kirokuvn/core/library/library_query.dart';
import 'package:kirokuvn/core/models/game.dart';
import 'package:kirokuvn/core/models/library_entry.dart';
import 'package:kirokuvn/core/models/vn_metadata.dart';
import 'package:kirokuvn/core/models/play_status.dart';

/// An entry is linked (has a VNDB id and cached metadata) when any of
/// [vnTitle], [altTitle] or [released] is given.
LibraryEntry _entry(
  int id,
  String title, {
  String? vnTitle,
  String? altTitle,
  String? released,
  DateTime? added,
  PlayStatus status = PlayStatus.notStarted,
  DateTime? lastPlayed,
}) {
  final linked = vnTitle != null || altTitle != null || released != null;
  return LibraryEntry(
    game: Game(
      id: id,
      title: title,
      exePath: 'a.exe',
      folderPath: '.',
      vndbId: linked ? 'v$id' : null,
      addedAt: added ?? DateTime(2026),
      status: status,
      lastPlayedAt: lastPlayed,
    ),
    metadata: linked
        ? VnMetadata(
            vndbId: 'v$id',
            title: vnTitle ?? title,
            altTitle: altTitle,
            released: released,
            syncedAt: DateTime(2026),
          )
        : null,
  );
}

List<int> _ids(List<LibraryEntry> entries) =>
    entries.map((e) => e.game.id).toList();

void main() {
  test('sorts by title ignoring case, A-Z by default', () {
    final result = const LibraryQuery().apply([
      _entry(1, 'beta'),
      _entry(2, 'Alpha'),
      _entry(3, 'Gamma'),
    ]);

    expect(_ids(result), [2, 1, 3]);
  });

  test('filters by play status', () {
    final entries = [
      _entry(1, 'a', status: PlayStatus.completed),
      _entry(2, 'b'),
    ];
    final result = const LibraryQuery(status: PlayStatus.completed)
        .apply(entries);
    expect(_ids(result), [1]);
  });

  test('sorts by last played, newest first, never played last', () {
    final entries = [
      _entry(1, 'a', lastPlayed: DateTime(2026, 1, 1)),
      _entry(2, 'b'),
      _entry(3, 'c', lastPlayed: DateTime(2026, 3, 1)),
    ];
    final query = const LibraryQuery().withSort(LibrarySort.lastPlayed);

    expect(_ids(query.apply(entries)), [3, 1, 2]);
    expect(_ids(query.copyWith(ascending: true).apply(entries)), [1, 3, 2]);
  });

  test('descending reverses the title order', () {
    final result = const LibraryQuery(ascending: false)
        .apply([_entry(1, 'beta'), _entry(2, 'Alpha'), _entry(3, 'Gamma')]);

    expect(_ids(result), [3, 1, 2]);
  });

  group('search', () {
    final entries = [
      _entry(1, 'ever17 copy', vnTitle: 'Ever17 -the out of infinity-'),
      _entry(2, 'Mahou', vnTitle: 'Mahoutsukai no Yoru', altTitle: '魔法使いの夜'),
      _entry(3, 'Other'),
    ];

    List<int> search(String text) =>
        _ids(LibraryQuery(search: text).apply(entries));

    test('matches the shown title, ignoring case', () {
      expect(search('OUT of'), [1]);
    });

    test('matches the title the user gave', () {
      expect(search('copy'), [1]);
    });

    test('matches the original-script title', () {
      expect(search('魔法'), [2]);
    });

    test('needs every word, in any order', () {
      expect(search('yoru mahou'), [2]);
      expect(search('yoru ever'), isEmpty);
    });

    test('a blank search keeps everything', () {
      expect(search('   '), hasLength(3));
    });
  });

  test('filters by VNDB link', () {
    final entries = [_entry(1, 'a', vnTitle: 'A'), _entry(2, 'b')];

    expect(_ids(const LibraryQuery(link: LinkFilter.linked).apply(entries)), [
      1,
    ]);
    expect(_ids(const LibraryQuery(link: LinkFilter.unlinked).apply(entries)), [
      2,
    ]);
  });

  test('picking a sort field selects its natural direction', () {
    expect(
      const LibraryQuery().withSort(LibrarySort.dateAdded).ascending,
      isFalse,
    );
    expect(
      const LibraryQuery(ascending: false)
          .withSort(LibrarySort.title)
          .ascending,
      isTrue,
    );
  });

  test('sorts by date added, newest first', () {
    final entries = [
      _entry(1, 'a', added: DateTime(2026, 1, 1)),
      _entry(2, 'b', added: DateTime(2026, 3, 1)),
      _entry(3, 'c', added: DateTime(2026, 2, 1)),
    ];
    final query = const LibraryQuery().withSort(LibrarySort.dateAdded);

    expect(_ids(query.apply(entries)), [2, 3, 1]);
    expect(_ids(query.copyWith(ascending: true).apply(entries)), [1, 3, 2]);
  });

  group('release date', () {
    final entries = [
      _entry(1, 'A', released: '2002-08-29'),
      _entry(2, 'B', released: '2010'),
      _entry(3, 'C', released: '2002'),
      _entry(4, 'D', released: 'TBA'),
      _entry(5, 'E', vnTitle: 'E'), // linked, but no release date
      _entry(6, 'F'), // not linked
    ];
    final newestFirst = const LibraryQuery().withSort(LibrarySort.releaseDate);

    test('newest first, TBA on top', () {
      expect(_ids(newestFirst.apply(entries)), [4, 2, 1, 3, 5, 6]);
    });

    test('oldest first; unknown dates stay last', () {
      final oldestFirst = newestFirst.copyWith(ascending: true);

      expect(_ids(oldestFirst.apply(entries)), [3, 1, 2, 4, 5, 6]);
    });
  });
}
