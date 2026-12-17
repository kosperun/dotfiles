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

Vaults: `~/Documents/My Documents (Notes)/{Personal,FamilyTree,Professional}`. Personal and FamilyTree also track `hotkeys.json` in their own git repos, so a `git pull` there is enough; Professional needs the copy.
