# obsidian.fish

Fish shell completions for [Obsidian CLI](https://obsidian.md/help/cli). Works with [Fisher](https://github.com/jorgebucaran/fisher), [Oh My Fish](https://github.com/oh-my-fish/oh-my-fish), or manual install.

## Requirements

- [Obsidian](https://obsidian.md/) 1.12+ with CLI enabled
- [Fish shell](https://fishshell.com/) 3.0+

## Install

### Fisher

```fish
fisher install nhannht/obsidian.fish
```

### Oh My Fish

```fish
omf install https://github.com/nhannht/obsidian.fish
```

### Manual

```fish
curl -sL https://raw.githubusercontent.com/nhannht/obsidian.fish/master/completions/obsidian.fish \
    -o ~/.config/fish/completions/obsidian.fish
```

## What you get

Tab completions for all 80+ Obsidian CLI commands:

```fish
obsidian <TAB>           # list all commands
obsidian search <TAB>    # show search options
obsidian plugin:<TAB>    # plugin subcommands
obsidian dev:<TAB>       # developer commands
```

### Covered commands

| Category | Commands |
|---|---|
| **Files** | `create`, `read`, `append`, `prepend`, `open`, `move`, `rename`, `delete`, `files`, `file`, `folder`, `folders` |
| **Daily notes** | `daily`, `daily:append`, `daily:prepend`, `daily:read`, `daily:path` |
| **Search** | `search`, `search:context`, `search:open` |
| **Links** | `backlinks`, `links`, `orphans`, `deadends`, `unresolved` |
| **Tags** | `tags`, `tag` |
| **Tasks** | `tasks`, `task` |
| **Properties** | `properties`, `property:set`, `property:read`, `property:remove` |
| **Plugins** | `plugins`, `plugin`, `plugin:enable`, `plugin:disable`, `plugin:install`, `plugin:uninstall`, `plugin:reload` |
| **Themes** | `themes`, `theme`, `theme:set`, `theme:install`, `theme:uninstall` |
| **Templates** | `templates`, `template:read`, `template:insert` |
| **Bookmarks** | `bookmarks`, `bookmark` |
| **Outline** | `outline` |
| **History** | `history`, `history:list`, `history:read`, `history:restore`, `history:open`, `diff` |
| **Sync** | `sync`, `sync:status`, `sync:history`, `sync:read`, `sync:restore`, `sync:open`, `sync:deleted` |
| **Publish** | `publish:site`, `publish:list`, `publish:status`, `publish:add`, `publish:remove`, `publish:open` |
| **Bases** | `bases`, `base:views`, `base:create`, `base:query` |
| **Workspace** | `workspace`, `workspaces`, `workspace:save`, `workspace:load`, `workspace:delete`, `tabs`, `tab:open`, `recents` |
| **Vault** | `vault`, `vaults` |
| **Misc** | `wordcount`, `random`, `random:read`, `unique`, `web`, `aliases`, `hotkeys`, `hotkey`, `commands`, `command`, `snippets`, `snippet:enable`, `snippet:disable` |
| **Developer** | `devtools`, `eval`, `dev:cdp`, `dev:console`, `dev:css`, `dev:debug`, `dev:dom`, `dev:errors`, `dev:mobile`, `dev:screenshot` |
| **System** | `help`, `version`, `reload`, `restart` |

## License

MIT
