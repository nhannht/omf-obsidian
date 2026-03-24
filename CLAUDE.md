# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

Oh My Fish (OMF) plugin that provides fish shell tab-completions for the Obsidian CLI (`obsidian` command). No build step, no dependencies beyond fish 3.0+ and OMF.

## Structure

- `init.fish` — OMF entry point (no-op; completions auto-load from `completions/`)
- `completions/obsidian.fish` — All completion definitions (~500 lines). Uses two helper functions:
  - `__obsidian_no_subcommand` — returns true when no subcommand is typed yet
  - `__obsidian_using_subcommand` — returns true when a specific subcommand is active
- Each Obsidian CLI command gets a block of `complete -c obsidian` calls with `-n` conditions using those helpers

## Development

No build or test commands. To test locally:

```fish
# Symlink into OMF packages
ln -s (pwd) ~/.local/share/omf/pkg/obsidian
# Reload completions
source completions/obsidian.fish
# Verify
complete -C 'obsidian '
```

## Testing

```bash
bash tests/review.sh     # full code review (linters + tests + coverage)
bats tests/              # run all tests
bats tests/helpers.bats  # run a single test file
bash tests/coverage.sh   # completion coverage report
```

## Conventions

- Completions use `complete -c obsidian -f` (file completions disabled globally)
- Subcommand arguments use `key=` style (e.g., `file=`, `path=`, `format=json`) matching Obsidian CLI's syntax
- Commands are organized alphabetically in the completions file
- Global options (like `--copy`, `vault=`) are skipped in the subcommand-detection helpers so they don't break context
