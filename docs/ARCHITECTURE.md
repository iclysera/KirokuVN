# Architecture

This document describes the intended structure of KirokuVN. It is a living
document and may change as the project evolves.

## Goals

- Keep the app lightweight and native on Windows.
- Make a future Android version possible without a large rewrite.
- Keep the code easy to understand for new contributors.

## Framework

KirokuVN is built with **Flutter** (Dart). See Issue #1 for the decision
record. Windows is the only supported target in v0.1; Android may be added
later with the same codebase.

## Layers

The code is split into three layers. Dependencies point in one direction:

```
ui  ->  core  <-  platform
```

| Layer      | Responsibility                                                      | Must NOT                                                           |
| ---------- | ------------------------------------------------------------------- | ------------------------------------------------------------------ |
| `core`     | Data models, VNDB API client, local database, caching, repositories | Use anything OS-specific (e.g. launching processes, opening files) |
| `platform` | Launching games, picking files/folders, opening the browser         | Contain business logic                                             |
| `ui`       | Screens, widgets, navigation, state management                      | Talk to the database or API directly                               |

`core` defines abstract interfaces (for example `GameLauncher`) and `platform`
provides the implementations per operating system. Adding Android later means
adding new implementations, not rewriting the app.
`main.dart` is the composition root: it creates the database, the VNDB
client and the platform implementations and passes them to the UI.
`AppServices` bundles what the UI needs and is created in `main.dart`

## Folder structure

```
lib/
├── main.dart
├── core/
│   ├── covers/          # cover download and local cache
│   ├── database/        # local database and DAOs
│   ├── launcher/        # GameLauncher interface, PlayTracker
│   ├── library/         # search, sort, filter and folder scanning
│   ├── models/          # Game, VnMetadata, ...
│   ├── repositories/    # combine database + API (e.g. LibraryRepository)
│   ├── system/          # other interfaces implemented by platform
│   │                    # (file picker, folder scanner, external links)
│   ├── titles/          # title suggestions from file names
│   └── vndb/            # VNDB API client, response mapping, vndb_text.dart
├── platform/
│   └── windows/
│       ├── windows_game_launcher.dart
│       ├── windows_file_picker.dart
│       ├── windows_folder_scanner.dart
│       ├── windows_app_storage.dart
│       └── windows_external_links.dart
└── ui/
    ├── library/         # library grid screen
    ├── game_detail/     # detail page
    ├── add_game/        # add game flow
    ├── scan_folder/     # add many games from a folder
    ├── edit_game/       # edit game page
    ├── settings/
    └── widgets/         # shared widgets (cover, text VNDB, search VNDB)
```

## Data flow (example: adding a game)

1. `ui/add_game` collects the `.exe` path (via the platform file picker).
2. The UI asks `LibraryRepository` to search VNDB.
3. `core/vndb` calls the VNDB API and maps the response to models.
4. The repository stores the game and its metadata in the local database.
5. The library screen reacts to the database change and shows the new game.

## Local data

- Game entries and cached VNDB metadata are stored in a local database so the
  library works offline.
- Files on disk (game folders) are never modified or deleted by the app.

## Out of scope

See [ROADMAP.md](ROADMAP.md) for the full list.
