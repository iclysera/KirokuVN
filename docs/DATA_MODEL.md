# Data Model

This document describes the planned local data model and how KirokuVN uses
the VNDB API. It is a living document and may change as the project evolves.

## Data sources

Metadata comes from the [VNDB API v2 (Kana)](https://api.vndb.org/kana).
VNDB data is subject to the VNDB Data License, and the API is free for
non-commercial use. KirokuVN is a non-commercial project and credits VNDB as
the data source.

The API is rate-limited (at the time of writing: 200 requests per 5 minutes).
KirokuVN therefore caches all fetched metadata locally and only contacts VNDB
when the user searches, links a game, or triggers a manual re-sync.

## Principles

- **User data and cached data are separate.** A re-sync only overwrites the
  cache and never touches user-owned data.
- **Everything optional is nullable.** VNDB fields such as release date,
  cover, and description can be missing.
- **The library works offline.** Metadata and covers are stored locally.
- **Game files are never modified or deleted.**

## Tables (v0.1)

### `games` (user-owned)

| Column           | Type     | Notes                                                                             |
| ---------------- | -------- | --------------------------------------------------------------------------------- |
| `id`             | integer  | Primary key                                                                       |
| `title`          | text     | Display title (initial guess, user-editable)                                      |
| `exe_path`       | text     | Path to the game executable                                                       |
| `folder_path`    | text     | Working directory used when launching                                             |
| `vndb_id`        | text?    | e.g. `v17`; null if not linked yet                                                |
| `added_at`       | integer  | Unix timestamp                                                                    |
| `status`         | text     | `notStarted`, `playing`, `completed`, `onHold` or `dropped`; default `notStarted` |
| `play_seconds`   | integer  | Total measured play time; default 0                                               |
| `last_played_at` | integer? | Unix timestamp of the last launch; null if never launched                         |

### `vn_metadata` (cache of VNDB data)

| Column           | Type     | Notes                                                     |
| ---------------- | -------- | --------------------------------------------------------- |
| `vndb_id`        | text     | Primary key, e.g. `v17`                                   |
| `title`          | text     | Main (romanized) title                                    |
| `alt_title`      | text?    | Title in the original script                              |
| `released`       | text?    | Stored as text: `YYYY-MM-DD`, `YYYY-MM`, `YYYY`, or `TBA` |
| `length_minutes` | integer? | Average of user-submitted play times                      |
| `length_votes`   | integer? | Number of play time votes                                 |
| `length_rating`  | integer? | Rough estimate 1-5, used only as a fallback               |
| `description`    | text?    | Synopsis; may contain VNDB formatting codes               |
| `developers`     | text?    | JSON array of developer names                             |
| `cover_url`      | text?    | Remote cover URL                                          |
| `cover_file`     | text?    | File name of the local cover copy                         |
| `synced_at`      | integer  | Unix timestamp of the last sync                           |

Notes:

- A game with `vndb_id = null` is valid. It is shown without metadata and can
  be linked later.
- Several games may reference the same `vndb_id` and share one cache row.
- Release dates are partial or non-date values in VNDB, so they are kept as
  text and parsed only for display and sorting.
- The synopsis may contain VNDB formatting codes and must be converted for
  display.
- The synopsis is shown with [url=...], [spoiler], [quote], [raw] and [code] interpreted.
  Other text in brackets is shown as written

## Local file storage

Covers are downloaded during sync and stored in the app's own data folder:

```
<app data>/
├── kirokuvn.sqlite
└── covers/
    └── <file name from the image URL, e.g. 12343.jpg>
```

- `cover_file` stores only the file name, never an absolute path, so the data
  folder can be moved.
- If the local file is missing, the app re-downloads it from `cover_url` when
  online and shows a placeholder otherwise.
- The location of the data folder is OS-specific. `core` defines an
  `AppStorage` interface and `platform` implements it for each OS (see
  [ARCHITECTURE.md](ARCHITECTURE.md)).
- On Windows, <app data> is the application support folder (getApplicationSupportDirectory),
  not the user's Documents folder

## VNDB queries used in v0.1

**Search** (add game flow):

```json
{
  "filters": [
    "search",
    "=",
    "<title>"
  ],
  "fields": "id, title, alttitle, released, image.thumbnail",
  "sort": "searchrank",
  "results": 10
}
```

**Fetch metadata** (link and re-sync):

```json
{
  "filters": [
    "id",
    "=",
    "<vndb id>"
  ],
  "fields": "title, alttitle, released, description, length, length_minutes, length_votes, image.url, developers{name}"
}
```

## Schema versions

- **1**: v0.1.0.
- **2**: adds `status`, `play_seconds` and `last_played_at` to `games`.

Migrations are written by hand in `AppDatabase.migration` and tested by
opening a database created with the old schema.

Only the launch flow changes the play fields (`LibraryRepository.recordLaunch`,
`addPlayTime`, `setStatus`). Editing a game never writes them.
