# 0xRD's Homebrew tap

Small, local, careful Mac apps and DFIR tools by [0xRD](https://github.com/0xRD), installable with
[Homebrew](https://brew.sh).

```sh
brew install --cask 0xrd/tap/hector
brew install --cask 0xrd/tap/gustave
brew install --cask 0xrd/tap/dyogene
brew install --cask 0xrd/tap/forhunt-viewer
brew install 0xrd/tap/forhunt
```

| | App | In one line |
|---|---|---|
| <img src="https://raw.githubusercontent.com/0xRD/hector/main/docs/images/hector-icon.png" width="48" alt=""> | [**Hector**](#hector) | See what runs on your Mac, what starts by itself and who it talks to, then block it. |
| <img src="https://raw.githubusercontent.com/0xRD/gustave/main/Resources/icon-1024.png" width="48" alt=""> | [**Gustave**](#gustave) | Dock window previews, an Option+Tab window switcher and per-device scroll direction. |
| <img src="https://raw.githubusercontent.com/0xRD/dyogene/main/Resources/icon-1024.png" width="48" alt=""> | [**Dyogène**](#dyogène) | See what takes space on your disk, and what you forgot, then tidy up safely. |
| <img src="https://raw.githubusercontent.com/0xRD/forhunt-viewer/master/packaging/icons/icon-256.png" width="48" alt=""> | [**forhunt-viewer**](#forhunt-viewer) | Open multi-GB forensic timelines instantly, filter, tag and export. |
| | [**forhunt**](#forhunt) | Very fast Windows event log and NTFS parsing for DFIR, made to be driven by an LLM. |

All apps need a Mac with Apple silicon and macOS 15 or later (`forhunt` also runs on Linux).

---

## Hector

**See what runs on your Mac, what starts by itself and who it talks to, then block it.**
Connections on a world map, launch agents and login items, processes, a security checkup, and
blocking by domain, list or country through a sandboxed helper. Also installs the `hector` command.
[Repository](https://github.com/0xRD/hector)

```sh
brew install --cask 0xrd/tap/hector
```

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/0xRD/hector/main/docs/images/connections-dark.png">
  <img src="https://raw.githubusercontent.com/0xRD/hector/main/docs/images/connections-light.png" alt="Hector's Connections screen: a world map with one line per destination and the apps that talk to them">
</picture>

## Gustave

**Hector's neighbour, for windows.** The windows of an app when you hover its Dock icon, a
Windows-style Option+Tab switcher across desktops, and scroll inversion per device (mouse one way,
trackpad the other). Offline, Accessibility permission only.
[Repository](https://github.com/0xRD/gustave)

```sh
brew install --cask 0xrd/tap/gustave
```

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/0xRD/gustave/main/docs/images/settings-dark.png">
  <img src="https://raw.githubusercontent.com/0xRD/gustave/main/docs/images/settings-light.png" width="460" alt="Gustave's settings window">
</picture>

## Dyogène

**See what takes space on your disk, and what you forgot.** A zoomable map where area is size and
"dust" is time since last use, the heaviest items with their last use, and known places to win
space back with what removing them costs. Removing anything needs a long press; 100% local,
metadata only. Ships a Claude skill that helps you tidy up without reading your files.
[Repository](https://github.com/0xRD/dyogene)

```sh
brew install --cask 0xrd/tap/dyogene
```

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/0xRD/dyogene/main/docs/images/map-dark.png">
  <img src="https://raw.githubusercontent.com/0xRD/dyogene/main/docs/images/map-light.png" alt="Dyogène's map on demo data: big tiles are big folders, sand and grain mean long unused">
</picture>

## forhunt-viewer

**Open multi-GB timeline CSVs instantly** (forhunt, EvtxECmd, Hayabusa...), with Excel-style
filters, sorting, tagging and export.
[Repository](https://github.com/0xRD/forhunt-viewer)

```sh
brew install --cask 0xrd/tap/forhunt-viewer
```

<img src="https://raw.githubusercontent.com/0xRD/forhunt-viewer/master/docs/screenshots/main.png" alt="forhunt-viewer's main window: a timeline with filters on columns">

## forhunt

**[Forensic Hunter](https://github.com/0xRD/forensic-hunter): very fast Windows forensics in one
binary.** Event logs (EVTX), `$MFT` and `$UsnJrnl`, prefetch, registry hives and Outlook mailboxes,
searched and turned into timelines, with compact output made for an LLM, plus a Claude skill for
checklist-driven investigations. macOS (Apple silicon) and Linux.

```sh
brew install 0xrd/tap/forhunt
```

<img src="https://raw.githubusercontent.com/0xRD/forensic-hunter/master/docs/demo.svg" alt="forhunt search on synthetic event logs: failed logons, an encoded PowerShell command and a cleared audit log">

---

Update everything with `brew update && brew upgrade`.

These apps are not notarized by Apple (no paid developer account), so macOS asks you to allow
each one once: System Settings, Privacy & Security, Open Anyway. Each release's SHA-256 is pinned
in its cask or formula and checked by Homebrew. Command-line formulae are not quarantined, so they
run without that step. Casks and formulae are updated by each project's release.
