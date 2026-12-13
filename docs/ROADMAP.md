# Roadmap

KirokuVN is in its early planning stage. This roadmap describes the intended
direction and may change as the project evolves.

## v0.1 — Library & VNDB Sync (Desktop)

Goal: a usable Windows app to organize and launch a local visual novel
collection, with metadata from VNDB.

### Library management

- [x] Add a game manually (select game folder and `.exe`)
- [x] Edit and remove game entries
- [x] Launch a game directly from the app
- [x] Browse the collection (grid view with covers)
- [x] Search, sort, and filter the library

### VNDB sync

- [x] Search VNDB and link a local entry to a VN
- [x] Fetch core metadata: title, developer, release date, estimated length,
      synopsis, cover image
- [x] Game detail page showing the synced metadata
- [x] Button to open the game's VNDB page in the browser
      (useful for checking the Releases tab for patches)
- [x] Manual re-sync of metadata
- [x] Cache metadata locally so the library works offline

## v0.2 — Richer Details

- [ ] Screenshot gallery with content filter (Safe / Suggestive / Explicit)
- [ ] Character list
- [x] Play time tracking and play status (Playing / Completed / etc.)
- [x] Automatic folder scanning to detect games

## v0.3 — Polish & First Public Release

- [ ] Installer / portable build
- [ ] Settings (language, library paths, content filter defaults)
- [ ] Documentation for users and contributors

## Future

- [ ] Android companion app
- [ ] Cross-device save data sync

## Out of Scope

- Distributing game files or patches
- Bypassing DRM
- Building a Windows x86 emulator from scratch
