# Obsidian settings

Obsidian keeps settings per vault, in each vault's `.obsidian/` folder. These are the copies I share between Macs.

## What's saved here

All my Obsidian settings are saved and tracked in this dotfiles repo, in this folder. It is the master copy: change a setting here, commit and push, then copy it into the vaults.

| File | What it is | Where it goes in a vault |
|---|---|---|
| `hotkeys.json` | Custom hotkeys (see below) | `.obsidian/hotkeys.json` |
| `app.json` | General app settings (editor, files and links) | `.obsidian/app.json` |
| `core-plugins.json` | Which core plugins are on | `.obsidian/core-plugins.json` |
| `community-plugins.json` | Which community plugins are on | `.obsidian/community-plugins.json` |
| `file-recovery.json` | File recovery settings | `.obsidian/file-recovery.json` |
| `obsidian.vimrc` | Vim key mappings for the Vimrc Support plugin | `.obsidian.vimrc` in the vault's top folder (note the leading dot) |
| `plugins/<plugin>/data.json` | Settings for Linter, Shell commands and Vimrc Support (settings only: install the plugins themselves from Obsidian) | `.obsidian/plugins/<plugin>/data.json` |
| `snippets/` | CSS snippets | `.obsidian/snippets/` |
| `themes/` | Themes: AnuPpuccin, Obsidian gruvbox, Shimmering Focus | `.obsidian/themes/` |

Plugin lists differ between vaults, so copy `community-plugins.json` and the plugin settings only into vaults that use those plugins.

## Hotkeys (`hotkeys.json`)

Only shortcuts that differ from Obsidian's defaults are stored ("Mod" = ⌘ on a Mac).

| Action | Shortcut |
|---|---|
| Toggle left sidebar | ⌘\ |
| Toggle right sidebar | ⌘⇧\ |
| Open file explorer | ⌘⇧E |
| Reveal current file in file explorer | ⌘⇧B |
| Move file to another folder | ⌘M |
| Search and replace in current file | ⌘F |
| Search in current file | ⌘⌥F |

Defaults I rely on, so they are not in the file: zoom in ⌘=, zoom out ⌘-, reset zoom ⌘0.

Older shortcuts I used to have are in this file's git history (`git log -p Obsidian/hotkeys.json`).

### How the hotkeys are shared (symlinks)

`hotkeys.json` in this folder is the only real copy. In every vault, `.obsidian/hotkeys.json` is a symlink to it, so all vaults on a Mac use the same hotkeys, and git carries them to the other Macs. Only the hotkeys are shared: plugins, themes and other settings stay separate in each vault.

**To change a hotkey:** reload the vault first (Command palette → Reload app without saving), change it in Settings → Hotkeys, then commit and push this repo. Obsidian saves through the symlink into this file. The vault repos show no change.

**On the other Mac:** `git pull` here, then reload the open vaults.

Reload before editing: Obsidian reads hotkeys only at startup, so a vault that has been open a while would save its old list over newer changes.

Anything Obsidian writes into `hotkeys.json` ends up in this public repo. That's only key bindings and command names, never notes.

### Install on a Mac

This repo must be cloned at `~/GitHubRepos/dotfiles`: the symlinks point to that full path, and a symlink cannot use `~`. If it lives elsewhere, the links point to nothing and Obsidian falls back to its default hotkeys.

Vaults (under `~/Documents/My Documents (Notes)/` on one Mac, `~/Documents/ObsidianVaults/` on another):

| Vault | How it gets the hotkeys |
|---|---|
| Personal (`PersonalNotes`) | The symlink is committed in the vault's own git repo: clone or `git pull` |
| FamilyTree | The symlink is committed in the vault's own git repo: clone or `git pull` |
| MyProgrammingNotes | The symlink is committed in the vault's own git repo: clone or `git pull`. It is a git repo inside the Professional folder, but I clone it and open it as a vault of its own, so it has its own `.obsidian/` |
| Professional | No git, no Obsidian Sync: create the symlink once by hand (below) |

Create the Professional link (adjust the vault path for the Mac):

```sh
ln -sf "$HOME/GitHubRepos/dotfiles/Obsidian/hotkeys.json" "<vault>/Professional/.obsidian/hotkeys.json"
```

Check a link with `ls -l "<vault>/.obsidian/hotkeys.json"`: it should show `-> .../dotfiles/Obsidian/hotkeys.json`.
