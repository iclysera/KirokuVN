# User Flow (MVP v0.1)

This document describes how a user moves through KirokuVN. It is a design
aid, not a final specification. Technology choices are intentionally left
out.

## 1. Overview

```mermaid
flowchart TD
    A[Open app] --> B{Library empty?}
    B -- Yes --> C[Empty state: Add your first game]
    B -- No --> D[Library grid]
    C --> E[Add game]
    C --> S[Add games from a folder]
    D --> E
    D --> S
    E --> F[Select game folder and .exe]
    F --> G[Search VNDB / link entry]
    G --> H[Metadata saved locally]
    H --> D
    S --> T[Choose parent folder, pick games]
    T --> D
    D --> I[Game detail page]
    I --> J[Play]
    I --> K[Open VNDB page in browser]
    I --> L[Re-sync metadata]
    I --> M[Edit / remove entry]
```

## 2. Flows

### 2.1 First launch

1. The app opens with an empty library.
2. An empty state explains what to do and shows an **Add game** button and
   an **Add games from a folder** link.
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
- Sort by title, date added, release date, or last played, in either
  direction. Games with an unknown release date or never played are always
  listed last.
- Filter by VNDB link (all, linked, not linked) and by play status.
- Search, sort and filter are not remembered between sessions.
- Clicking a card opens the detail page.

### 2.4 Game detail page

Shows: cover, title, developer, release date, estimated length, play time,
last played date, play status (a picker), synopsis.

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

### 2.6 Add games from a folder

1. User clicks the folder icon in the library toolbar (or **Add games from a
   folder** on the empty library) and chooses a parent folder, for example
   `D:\VN`.
2. The app looks at each direct subfolder of it. A subfolder is a game if it
   has at least one `.exe` directly inside. Installers and helpers
   (uninstallers, Visual C++ and DirectX setups, crash handlers) are ignored.
   Deeper folders are not searched.
3. The app lists the games found. The title is taken from the folder name.
   - One `.exe`: it is used and the game is checked.
   - Several `.exe` files: the one named like the folder is used. If none
     matches, the user chooses it from a list; the game is checked once an
     `.exe` is chosen.
   - A game whose `.exe` is already in the library is shown as "Already in
     your library" and cannot be checked.
4. User adjusts the checked games and clicks **Add**. The games are added
   without a VNDB link, because searching VNDB for many games would use up
   its rate limit and could link the wrong entry. The user links them later
   with **Edit**.

## 3. Edge cases

| Situation                             | Expected behavior                                                                                                                                     |
| ------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------- |
| `.exe` was moved or deleted           | Show a "Game file not found" dialog with the missing path and a **Locate file** button                                                                |
| Same game added twice                 | Warn and ask for confirmation when the `.exe` is already in the library. Two games linked to the same VN are allowed (for example different versions) |
| VNDB is unreachable                   | Add the game without metadata; offer to sync later; show cached data offline                                                                          |
| No VNDB match                         | Allow adding without a link, or retry with another search term                                                                                        |
| Game fails to launch                  | Show a clear error; do not crash the app                                                                                                              |
| Folder contains multiple `.exe` files | User chooses the correct one manually                                                                                                                 |
| Scanned folder has no game folders    | Say so and offer to choose another folder                                                                                                             |
| Scanned folder cannot be read         | Show a message; nothing is added                                                                                                                      |

## 4. Decisions

- **Games are added by the user.** One at a time, or in a batch from a folder
  scan (v0.2). A scan only looks one level deep and never links to VNDB by
  itself.
- **Play time is the lifetime of the process KirokuVN started;** there is no
  system-wide process tracking.
