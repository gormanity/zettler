# zettler

A personal CLI for journaling and note-taking in the Zettelkasten style. Notes are plain Markdown with YAML frontmatter, stored in a vault directory of your choosing. Designed to work alongside Obsidian.

## Installation

### mise

Install the prebuilt CLI for macOS, Linux or
Windows (x86-64 and ARM64) with [mise](https://mise.jdx.dev/):

```sh
mise use -g packslip:github.com/gormanity/zettler@latest
```

If you already manage Zettler through mise's Go backend, replace its entry in
`~/.config/mise/config.toml` under `[tools]` with
`"packslip:github.com/gormanity/zettler" = "latest"` and run `mise install`.

### Homebrew

Install the latest stable binary on macOS or Linux (x86-64 and ARM64).
Homebrew verifies the archive checksum. Go is only required for development builds.

```sh
brew tap gormanity/zettler https://github.com/gormanity/zettler.git
brew install zettler
```

Use `brew upgrade zettler` for new releases. To build from `main` instead,
use `brew install --HEAD zettler` after tapping the repository.

### From source

```sh
git clone https://github.com/gormanity/zettler.git
cd zettler
make install
```

Requires Go 1.20+. The binary is installed to `$GOPATH/bin`.

## Configuration

Create `~/.config/zettler/config.toml`:

```toml
vault = "/path/to/your/notes"
editor = ""  # optional, falls back to $EDITOR
```

The vault can be any directory. Zettler will create `inbox/` and `journal/` subdirectories as needed.

## Commands

| Command | Description |
|---|---|
| `zettler new [title]` | Create a note in `inbox/`. Use `--dir` for a path relative to vault root, or `.` for the current directory. |
| `zettler journal [date]` | Open today's journal entry, creating it if missing. Accepts `yesterday` or `YYYY-MM-DD`. |
| `zettler edit <slug>` | Find and open a note by its filename slug. |
| `zettler list` | List all notes in the vault. |
| `zettler scratch` | Open a throwaway file in `$TMPDIR`. |

## Note Format

```markdown
---
title: "My Note"
created: 2026-02-25
tags: []
---
```

Filenames use kebab-case slugs derived from the title (e.g. `my-note.md`).

Journal entries include a blank `location:` field in their frontmatter:

```markdown
---
title: "Journal - February 24, 2026"
created: 2026-02-24
location:
tags: []
---
```
