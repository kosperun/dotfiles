# Obsidian settings

Obsidian keeps settings per vault, in each vault's `.obsidian/` folder. These are the copies I share between Macs.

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

### Install on a Mac

Quit Obsidian (or don't touch Settings → Hotkeys until reloaded), then copy into each vault:

```sh
cp ~/GitHubRepos/dotfiles/Obsidian/hotkeys.json "<vault>/.obsidian/hotkeys.json"
```

Vaults (under `~/Documents/My Documents (Notes)/` on one Mac, `~/Documents/ObsidianVaults/` on another):

| Vault | How it gets the hotkeys |
|---|---|
| Personal (`PersonalNotes`) | Tracks `hotkeys.json` in its own git repo: `git pull` |
| FamilyTree | Tracks `hotkeys.json` in its own git repo: `git pull` |
| MyProgrammingNotes | Tracks `hotkeys.json` in its own git repo: `git pull`. It is a git repo inside the Professional folder, but I clone it and open it as a vault of its own, so it has its own `.obsidian/` |
| Professional | No git, no Obsidian Sync: copy the file with the command above |

When the hotkeys change, update all four vaults, and commit and push in the three git repos.
