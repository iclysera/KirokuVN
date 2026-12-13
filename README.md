# KirokuVN

A Windows desktop app to organize and launch your local visual novel
collection, with metadata from [VNDB](https://vndb.org).

> **Status: early development.** The v0.1 features work (library, VNDB
> sync, launching games), but there is no installer yet. See the
> [roadmap](docs/ROADMAP.md) for what is planned.

## What it does

KirokuVN is built for visual novels you run directly from an `.exe` (for
example DRM-free Japanese releases). You point the app at a game, link it to
its VNDB entry, and it keeps a browsable library you can launch games from.

Later versions are planned to add screenshots with a content filter,
characters, play time tracking, and possibly an Android companion app.

## What it does not do

- It does not distribute game files or patches.
- It does not bypass DRM.
- It never modifies or deletes your game files.

Installing patches (for example translations) is up to you.

## Features (v0.1)

- Add games manually (game folder and `.exe`)
- Browse your collection as a grid with covers; search, sort, and filter
- Launch a game directly from the app
- Link a game to VNDB and show its metadata: title, developer, release date,
  estimated length, synopsis, and cover
- Open the game's VNDB page in your browser (handy for finding patches)
- Work offline using locally cached metadata and covers

## Download

Get the latest build from the [Releases](https://github.com/IqbalPTI22/KirokuVN/releases)
page, unzip it anywhere, and run `kirokuvn.exe`. There is no installer yet.

Requirements:

- Windows 10 or 11 (64-bit)
- [Microsoft Visual C++ Redistributable (x64)](https://learn.microsoft.com/cpp/windows/latest-supported-vc-redist).
  If the app does not start and Windows reports a missing `VCRUNTIME140.dll`
  or `MSVCP140.dll`, install it.

Windows SmartScreen may warn about an unknown publisher, because the app is
not code-signed yet. Choose "More info" and then "Run anyway" if you trust
the download.

## Tech

Built with [Flutter](https://flutter.dev). Windows is the only supported
target for now. See [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) for the
code structure.

## Running from source

Requirements:

- [Flutter SDK](https://docs.flutter.dev/get-started/install/windows/desktop)
- Visual Studio with the "Desktop development with C++" workload

```bash
git clone https://github.com/IqbalPTI22/KirokuVN.git
cd KirokuVN
flutter pub get
flutter run -d windows
```

Run `flutter doctor` first to check your setup. The Android toolchain is not
required.

## Documentation

- [Roadmap](docs/ROADMAP.md)
- [User flow](docs/USER_FLOW.md)
- [Architecture](docs/ARCHITECTURE.md)
- [Data model](docs/DATA_MODEL.md)
- [Vision](docs/VISION.md)

## Contributing

The project is at an early stage. Issues labeled `good first issue` will be
added as the codebase takes shape. Feel free to open an issue to discuss ideas
or report problems.

## Credits

Visual novel metadata and covers come from [VNDB](https://vndb.org) and are
subject to the [VNDB Data License](https://vndb.org/d17#4). KirokuVN is a
non-commercial project and is not affiliated with VNDB.

## License

[MIT](LICENSE)
