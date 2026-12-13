# Vision

This document explains why KirokuVN exists, who it is for, and where it is
heading. For concrete plans, see [ROADMAP.md](ROADMAP.md). For how the code
is organized, see [ARCHITECTURE.md](ARCHITECTURE.md).

## The problem

Many visual novels, especially DRM-free Japanese releases, are run directly
from an `.exe` inside a folder. Once a collection grows, it ends up scattered
across drives and folders, with no cover art, no notes on what each game is,
and no quick way to launch or look up a title.

## What KirokuVN is

KirokuVN is a library manager and launcher for your own local visual novel
collection. You point it at a game, link it to its [VNDB](https://vndb.org)
entry, and get a browsable library with covers and metadata that you can
launch games from.

It is meant to be:

- **Simple.** Adding a game takes a few clicks. The app does not get in the
  way between you and the game.
- **Local-first.** Your library lives on your computer and works offline.
  The network is only used to fetch metadata from VNDB.
- **Respectful of your files.** The app never modifies or deletes your game
  files. Removing an entry only removes it from the library.
- **In your control.** You decide what is in the library, which patches to
  install, and how games are run.

## Who it is for

People who play visual novels they run directly from an `.exe` and want a
tidy, searchable collection. KirokuVN is built mainly with DRM-free Japanese
releases in mind. Installing patches, such as English or Indonesian
translations, is left to the user.

## Principles

1. **Your data is yours.** User-owned data (your titles, paths, and later your
   play status) is kept separate from cached VNDB data. A re-sync never
   overwrites what you entered.
2. **Everything optional is optional.** A game without a VNDB link is a valid
   game. Missing metadata never blocks adding or launching a game.
3. **Fail gracefully.** A missing file, an unreachable VNDB, or a failed
   launch produces a clear message, never a crash.
4. **Be a good citizen of VNDB.** Metadata is cached locally and VNDB is only
   contacted when needed, to stay within its rate limits. VNDB is credited as
   the data source.
5. **Keep platform code separate.** Logic that does not depend on the
   operating system stays in `core`, so new platforms mean new
   implementations, not a rewrite.

## Direction

### Now: a solid Windows app (v0.1 to v0.3)

- **v0.1** delivers the core: library, VNDB sync, launching games, and
  offline use.
- **v0.2** enriches the detail page: screenshots with a content filter
  (Safe / Suggestive / Explicit), a character list, play time tracking and
  play status, and automatic folder scanning.
- **v0.3** prepares the first public release: installer or portable build,
  settings, and documentation for users and contributors.

### Later: Android companion (exploratory)

Once the desktop version is mature, we want to explore an Android version.
The idea is that a user copies an already prepared (and already patched) game
folder from their PC to their phone, and KirokuVN manages the library there
too, with save data that can be synced between devices.

This is a long-term idea, not a promise. Some questions are still open, for
example how games would actually run on Android. KirokuVN will not build its
own Windows emulator. Any approach will rely on tools the user chooses to
install, and will be decided when the desktop version is stable.

## What KirokuVN will not do

- Distribute game files or patches.
- Bypass DRM (including Steam DRM).
- Build a Windows x86 emulator from scratch.
- Modify or delete the user's game files.

## How we know it is working

- A new user can add their first game and launch it within a few minutes.
- The library stays fast and usable with hundreds of games.
- The app keeps working when VNDB or the internet is unavailable.
- Contributors can find their way around the code using the docs.
