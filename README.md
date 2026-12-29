# Homebrew Tap

A collection of macOS applications and command-line tools available through Homebrew.

## Requirements

- macOS for casks. See formula descriptions for Linux support.
- [Homebrew](https://brew.sh/) installed on your system

If Homebrew is not installed yet, run the following command in Terminal:

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

## Add the tap

```bash
brew tap joynik/tap
```

## Available casks

macOS applications installed through Homebrew Cask.

| Package | Description | Install |
| --- | --- | --- |
| [cardinal](https://github.com/franciscoxc/cardinal) | Fastest file searching tool for macOS | `brew install --cask joynik/tap/cardinal` |
| [diycat](https://github.com/Joynik/DIYCat) | Local catalog for electronic components and DIY projects | `brew install --cask joynik/tap/diycat` |
| [dustclean](https://github.com/Joynik/DustClean) | Preview and clean selected files, folders and developer caches | `brew install --cask joynik/tap/dustclean` |
| [imgo](https://github.com/meowtec/imgo) | Image optimization app for macOS. | `brew install --cask joynik/tap/imgo` |
| [machstruct](https://github.com/lustech/MachStruct) | Native macOS viewer and editor for JSON, XML, YAML, CSV | `brew install --cask joynik/tap/machstruct` |
| [mackeep](https://github.com/Joynik/mackeep) | Backup and keep your application settings in sync | `brew install --cask joynik/tap/mackeep` |
| [ohmyhf](https://github.com/fzlzjerry/ohmyhf/) | Unofficial cross-platform desktop client for the Hugging Face Hub | `brew install --cask joynik/tap/ohmyhf` |
| [omniroute](https://github.com/diegosouzapw/OmniRoute/) | The Free AI Gateway | `brew install --cask joynik/tap/omniroute` |
| [openbot](https://github.com/nightly-labs/openbot) | Local-first desktop workspace for AI agents (Apple Silicon) | `brew install --cask joynik/tap/openbot` |
| [patchbay](https://github.com/Joynik/Patchbay) | Manage MCP server configurations across AI agents | `brew install --cask joynik/tap/patchbay` |
| [octodeck](https://github.com/Joynik/OctoDeck) | Manage Homebrew packages, global tools and developer utilities | `brew install --cask joynik/tap/octodeck` |
| [virustotal](https://github.com/Jerry23011/VirusTotal-macOS/) | An elegant VirusTotal client built with Swift and SwiftUI | `brew install --cask joynik/tap/virustotal` |

## Available formulae

Command-line tools and services installed through Homebrew.

| Package | Description | Install |
| --- | --- | --- |
| [gitsync](https://github.com/Joynik/GitSync) | Automatic Git repository synchronization with file watching. macOS ARM64 and Linux ARM64/x86-64 (glibc 2.39 or later). | `brew install joynik/tap/gitsync` |
| [kitflow](https://github.com/Joynik/KitFlow) | Start projects and maintain configuration standards | `brew install joynik/tap/kitflow` |
| [mackeep-cli](https://github.com/Joynik/mackeep) | Backup and keep your application settings in sync | `brew install joynik/tap/mackeep-cli` |
| [pi](https://github.com/earendil-works/pi) | Extensible AI coding agent for the terminal | `brew install joynik/tap/pi` |
| [qdrant](https://qdrant.tech) | Vector search engine and database for AI applications | `brew install joynik/tap/qdrant` |
| [sculta](https://github.com/wrong-nebula/sculta) | 3D modeling CLI and MCP server for macOS on Apple Silicon | `brew install joynik/tap/sculta` |

## Installation

Install a cask:

```bash
brew install --cask joynik/tap/<cask>
```

Install a formula:

```bash
brew install joynik/tap/<formula>
```

Replace `<cask>` or `<formula>` with a package name from the tables above.

## Run GitSync as a service

1. Run `gitsync init` to create a configuration file.
2. Open the file printed by the command and replace the example repositories with your own. Use
   absolute paths.
3. Run `brew services start gitsync` as the same user. On Linux, this requires a running systemd
   user session.

Check the service with `brew services info gitsync`. The log is at
`$(brew --prefix)/var/log/gitsync.log`. Stop the service with
`brew services stop gitsync`.
