# User Flow (MVP v0.1)

This document describes how a user moves through KirokuVN in the first
version. It is a design aid, not a final specification. Technology choices
are intentionally left out.

## 1. Overview

```mermaid
flowchart TD
    A[Open app] --> B{Library empty?}
    B -- Yes --> C[Empty state: Add your first game]
    B -- No --> D[Library grid]
    C --> E[Add game]
    D --> E
    E --> F[Select game folder and .exe]
    F --> G[Search VNDB / link entry]
    G --> H[Metadata saved locally]
    H --> D
    D --> I[Game detail page]
    I --> J[Play]
    I --> K[Open VNDB page in browser]
    I --> L[Re-sync metadata]
    I --> M[Edit / remove entry]
```

## 2. Flows

### 2.1 First launch

1. The app opens with an empty library.
2. An empty state explains what to do and shows an **Add game** button.
3. The default UI language is English.

### 2.2 Add a game

1. User clicks **Add game**.
2. User selects the game's `.exe` file. The parent folder is suggested as the
   game folder.
3. The app suggests search terms from the game folder name and the `.exe`
   file name, and searches VNDB with the folder name right away.
4. User picks the matching visual novel. If the suggestions do not match the
   game's title, the user types a search term manually.
   - If nothing matches, user can skip linking and add the game without
     metadata (it can be linked later).
5. The app fetches the metadata and saves it locally.
6. The game appears in the library grid.

### 2.3 Browse the library

- Grid view with cover images and titles.
- Search matches the title shown, the title the user gave, and the title in
  the original script. Every word must match, in any order.
- Sort by title, date added, or release date, in either direction. Games with
  an unknown release date are always listed last.
- Filter by VNDB link: all, linked, or not linked.
- Search, sort and filter are not remembered between sessions.
- Clicking a card opens the detail page.
- Sort by last played; filter by play status.

### 2.4 Game detail page

Shows: cover, title, developer, release date, estimated length, synopsis.

Actions:

- **Play**: launches the game's `.exe`.
- **Open on VNDB**: opens the VNDB page in the default browser, so the user
  can check the Releases tab for patches.
- **Re-sync**: refreshes metadata from VNDB.
- **Remove**: deletes the entry (the game files on disk are never deleted).
- **Edit**: opens an edit page to change the title, the `.exe` path and the
  game folder, and to link, change or remove the VNDB link. Game files on
  disk are never modified.

### 2.5 Launch a game

1. User clicks **Play**.
2. The app starts the `.exe` with the game folder as the working directory.
3. The app stays usable while the game runs.
4. A game that was "Not started" becomes "Playing". Other statuses are not
   changed automatically.
5. When the game process ends, its running time is added to the play time.
   Sessions shorter than one minute are not counted.

Known limits: games that start through a launcher that exits right away are
not measured correctly, and a session is lost if KirokuVN is closed while the
game is running.

## 3. Edge cases

| Situation                             | Expected behavior                                                                                                                                     |
| ------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------- |
| `.exe` was moved or deleted           | Show a "Game file not found" dialog with the missing path and a **Locate file** button                                                                |
| Same game added twice                 | Warn and ask for confirmation when the `.exe` is already in the library. Two games linked to the same VN are allowed (for example different versions) |
| VNDB is unreachable                   | Add the game without metadata; offer to sync later; show cached data offline                                                                          |
| No VNDB match                         | Allow adding without a link, or retry with another search term                                                                                        |
| Game fails to launch                  | Show a clear error; do not crash the app                                                                                                              |
| Folder contains multiple `.exe` files | User chooses the correct one manually                                                                                                                 |

## 4. Decisions

- **Manual only in v0.1.** Games are added one at a time by the user.
  Automatic folder scanning is a possible future feature.
