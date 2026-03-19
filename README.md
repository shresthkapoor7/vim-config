# Neovim Setup Guide

Learning neovim

![Grep](screenshots/1.jpg)
![Terminal](screenshots/2.jpg)

---

## Table of Contents

1. [The Basics (Modes)](#1-the-basics-modes)
2. [Moving Around](#2-moving-around)
3. [Editing Text](#3-editing-text)
4. [Saving and Quitting](#4-saving-and-quitting)
5. [File Explorer (nvim-tree)](#5-file-explorer-nvim-tree)
6. [Finding Files (Telescope)](#6-finding-files-telescope)
7. [Tabs and Buffers](#7-tabs-and-buffers)
8. [Splitting Windows](#8-splitting-windows)
9. [LSP — Code Intelligence](#9-lsp--code-intelligence)
10. [Autocomplete](#10-autocomplete)
11. [Git (gitsigns + lazygit)](#11-git-gitsigns--lazygit)
12. [Terminal](#12-terminal)
13. [Commenting Code](#13-commenting-code)
14. [Surround](#14-surround)
15. [Formatting](#15-formatting)
16. [Diagnostics Panel (Trouble)](#16-diagnostics-panel-trouble)
17. [Plugin Manager (Lazy)](#17-plugin-manager-lazy)
18. [LSP Server Manager (Mason)](#18-lsp-server-manager-mason)
19. [Which-Key — Forget Nothing](#19-which-key--forget-nothing)
20. [Full Keymap Reference](#20-full-keymap-reference)

---

## 1. The Basics (Modes)

Neovim is modal — it has different modes for different things. This is the core concept.

| Mode        | What it does                   | How to enter                             |
| ----------- | ------------------------------ | ---------------------------------------- |
| **Normal**  | Navigate, run commands         | `Esc` from any mode                      |
| **Insert**  | Type text like a normal editor | `i`                                      |
| **Visual**  | Select text                    | `v` (char), `V` (line), `Ctrl+v` (block) |
| **Command** | Run `:` commands               | `:` from Normal mode                     |

**The golden rule:** When in doubt, press `Esc` to get back to Normal mode.

---

## 2. Moving Around

You already know `h j k l`. Here's everything on top of that.

### Basic Movement

| Key      | Action                                     |
| -------- | ------------------------------------------ |
| `h`      | Left                                       |
| `j`      | Down                                       |
| `k`      | Up                                         |
| `l`      | Right                                      |
| `w`      | Jump forward one word                      |
| `b`      | Jump back one word                         |
| `e`      | Jump to end of word                        |
| `0`      | Jump to start of line                      |
| `$`      | Jump to end of line                        |
| `gg`     | Jump to top of file                        |
| `G`      | Jump to bottom of file                     |
| `{`      | Jump to previous empty line (paragraph up) |
| `}`      | Jump to next empty line (paragraph down)   |
| `Ctrl+d` | Scroll down half a page                    |
| `Ctrl+u` | Scroll up half a page                      |
| `zz`     | Center the screen on your cursor           |

### Numbers + Movement

You can prefix any movement with a number. For example:

- `5j` — move down 5 lines
- `3w` — jump forward 3 words
- `10k` — move up 10 lines

---

## 3. Editing Text

All of these are done from **Normal mode**.

### Entering Insert Mode

| Key | What happens                   |
| --- | ------------------------------ |
| `i` | Insert before cursor           |
| `a` | Insert after cursor            |
| `I` | Insert at start of line        |
| `A` | Insert at end of line          |
| `o` | Open new line below and insert |
| `O` | Open new line above and insert |

### Deleting

| Key         | What happens                      |
| ----------- | --------------------------------- |
| `x`         | Delete character under cursor     |
| `dd`        | Delete current line               |
| `dw`        | Delete from cursor to end of word |
| `d$` or `D` | Delete to end of line             |
| `5dd`       | Delete 5 lines                    |

### Copying and Pasting

In Neovim, "yank" = copy, "put" = paste.

| Key  | What happens        |
| ---- | ------------------- |
| `yy` | Copy current line   |
| `yw` | Copy word           |
| `y$` | Copy to end of line |
| `p`  | Paste after cursor  |
| `P`  | Paste before cursor |

> Your clipboard is synced with the system — you can copy from a browser and paste with `p`, or yank in Neovim and paste anywhere with `Cmd+V`.

### Undo and Redo

| Key      | Action |
| -------- | ------ |
| `u`      | Undo   |
| `Ctrl+r` | Redo   |

### Search and Replace

| Key              | Action                                   |
| ---------------- | ---------------------------------------- |
| `/word`          | Search forward for "word"                |
| `?word`          | Search backward for "word"               |
| `n`              | Next match                               |
| `N`              | Previous match                           |
| `Esc`            | Clear search highlights                  |
| `:%s/old/new/g`  | Replace all "old" with "new" in file     |
| `:%s/old/new/gc` | Same, but ask for confirmation each time |

---

## 4. Saving and Quitting

| Key         | Action                          |
| ----------- | ------------------------------- |
| `Space + w` | Save file                       |
| `Space + q` | Quit                            |
| `:w`        | Save                            |
| `:q`        | Quit (fails if unsaved changes) |
| `:wq`       | Save and quit                   |
| `:q!`       | Quit without saving (force)     |
| `:wqa`      | Save and quit all windows       |

> `Space` is your **leader key** — most custom shortcuts start with it.

---

## 5. File Explorer (nvim-tree)

Like VS Code's sidebar.

| Key          | Action                               |
| ------------ | ------------------------------------ |
| `Space + e`  | Toggle the file explorer open/closed |
| `Space + ef` | Reveal current file in explorer      |

### Inside the explorer

| Key     | Action                                      |
| ------- | ------------------------------------------- |
| `Enter` | Open file                                   |
| `a`     | Create new file (type name and press Enter) |
| `d`     | Delete file                                 |
| `r`     | Rename file                                 |
| `c`     | Copy file                                   |
| `p`     | Paste file                                  |
| `x`     | Cut file                                    |
| `H`     | Toggle hidden files (.dotfiles)             |
| `q`     | Close the explorer                          |

---

## 6. Finding Files (Telescope)

Telescope is the fuzzy finder — like VS Code's `Cmd+P`. Press the key, start typing, and it narrows down results instantly.

| Key          | Action                                   |
| ------------ | ---------------------------------------- |
| `Space + ff` | Find files by name                       |
| `Space + fg` | Search text across all files (live grep) |
| `Space + fr` | Recently opened files                    |
| `Space + fb` | Switch between open buffers              |
| `Space + fs` | Search for word under your cursor        |
| `Space + fh` | Search Neovim help docs                  |
| `Space + fd` | Find all LSP errors/warnings             |
| `Space + ft` | Find all TODO/FIXME comments             |
| `Space + fc` | Find and run commands                    |

### Inside Telescope

| Key                 | Action                        |
| ------------------- | ----------------------------- |
| Type anything       | Filter results                |
| `Ctrl+j` / `Ctrl+k` | Move down/up in results       |
| `Enter`             | Open selected file            |
| `Ctrl+v`            | Open in vertical split        |
| `Ctrl+x`            | Open in horizontal split      |
| `Ctrl+q`            | Send results to quickfix list |
| `Esc`               | Close                         |

---

## 7. Tabs and Buffers

Neovim uses "buffers" instead of tabs. Every file you open becomes a buffer. The tab bar at the top (bufferline) shows them.

| Key          | Action                      |
| ------------ | --------------------------- |
| `Shift+l`    | Go to next buffer (tab)     |
| `Shift+h`    | Go to previous buffer (tab) |
| `Space + bd` | Close current buffer        |

---

## 8. Splitting Windows

Like VS Code's split editor.

| Key          | Action                          |
| ------------ | ------------------------------- |
| `Space + sv` | Split vertically (side by side) |
| `Space + sh` | Split horizontally (top/bottom) |
| `Space + se` | Make all splits equal size      |
| `Space + sx` | Close current split             |
| `Ctrl+h`     | Move focus to left split        |
| `Ctrl+l`     | Move focus to right split       |
| `Ctrl+j`     | Move focus to split below       |
| `Ctrl+k`     | Move focus to split above       |
| `Ctrl+Arrow` | Resize the current split        |

---

## 9. LSP — Code Intelligence

LSP (Language Server Protocol) gives you VS Code-level code intelligence. It's automatically active when you open a supported file (TypeScript, Python, Lua, HTML, CSS, JSON, etc.).

| Key          | Action                                           |
| ------------ | ------------------------------------------------ |
| `gd`         | Go to definition                                 |
| `gD`         | Go to declaration                                |
| `gr`         | Show all references                              |
| `gi`         | Go to implementation                             |
| `gt`         | Go to type definition                            |
| `K`          | Show hover docs (press again to enter the popup) |
| `Ctrl+s`     | Show function signature help                     |
| `Space + rn` | Rename symbol everywhere                         |
| `Space + ca` | Code actions (auto-fix, imports, etc.)           |
| `Space + d`  | Show diagnostics for current line                |
| `[d`         | Jump to previous error/warning                   |
| `]d`         | Jump to next error/warning                       |
| `Space + lf` | Format current file with LSP                     |

---

## 10. Autocomplete

Autocomplete appears automatically as you type. It uses your language server, snippets, and open buffers.

| Key                 | Action                                 |
| ------------------- | -------------------------------------- |
| `Ctrl+Space`        | Manually trigger autocomplete          |
| `Ctrl+j`            | Select next suggestion                 |
| `Ctrl+k`            | Select previous suggestion             |
| `Tab`               | Select next / expand snippet           |
| `Shift+Tab`         | Select previous / jump back in snippet |
| `Enter`             | Confirm selected suggestion            |
| `Ctrl+e`            | Close the popup                        |
| `Ctrl+b` / `Ctrl+f` | Scroll through the docs popup          |

---

## 11. Git (gitsigns + lazygit)

### Gitsigns — Git in the gutter

The colored bar on the left side of lines shows what changed vs the last commit.

- **Green bar** — new line
- **Orange bar** — modified line
- **Red triangle** — deleted line

| Key          | Action                          |
| ------------ | ------------------------------- |
| `]h`         | Jump to next changed hunk       |
| `[h`         | Jump to previous changed hunk   |
| `Space + hp` | Preview the change in a popup   |
| `Space + hs` | Stage this hunk                 |
| `Space + hr` | Reset/discard this hunk         |
| `Space + hS` | Stage entire file               |
| `Space + hR` | Reset entire file               |
| `Space + hu` | Unstage last staged hunk        |
| `Space + hb` | Show git blame for current line |
| `Space + hd` | Diff current file vs HEAD       |
| `Space + tb` | Toggle inline blame on/off      |

### LazyGit — Full Git UI

| Key          | Action                   |
| ------------ | ------------------------ |
| `Space + lg` | Open LazyGit full-screen |

Inside LazyGit, press `?` for help. It's a full Git UI — stage, commit, push, branch, rebase, all from here. Press `q` to close.

---

## 12. Terminal

| Key      | Action                   |
| -------- | ------------------------ |
| `Ctrl+\` | Toggle floating terminal |

### Inside the terminal

| Key            | Action                                                  |
| -------------- | ------------------------------------------------------- |
| `Esc`          | Exit terminal mode (so you can use Normal mode keymaps) |
| `Ctrl+h/j/k/l` | Move to another split from the terminal                 |
| `Ctrl+\` again | Close the terminal                                      |

---

## 13. Commenting Code

| Key           | Action                                             |
| ------------- | -------------------------------------------------- |
| `gcc`         | Toggle comment on current line (Normal mode)       |
| `gc` + motion | Comment a range, e.g. `gc5j` comments 5 lines down |
| `gc`          | Toggle comment on selected lines (Visual mode)     |

---

## 14. Surround

Add, change, or remove surrounding characters like quotes, brackets, tags.

| Key     | Action                         | Example                  |
| ------- | ------------------------------ | ------------------------ |
| `ysiw"` | Surround word with `"`         | `hello` → `"hello"`      |
| `ysiw(` | Surround word with `()`        | `hello` → `(hello)`      |
| `cs"'`  | Change `"` to `'`              | `"hello"` → `'hello'`    |
| `ds"`   | Delete surrounding `"`         | `"hello"` → `hello`      |
| `dst`   | Delete surrounding HTML tag    | `<b>hello</b>` → `hello` |
| `yss)`  | Surround entire line with `()` |                          |

In Visual mode: select text then `S"` to surround selection with `"`.

---

## 15. Formatting

Files are **auto-formatted on save** using Prettier (JS/TS/CSS/HTML/JSON), Black (Python), and Stylua (Lua).

To format manually:

| Key          | Action                    |
| ------------ | ------------------------- |
| `Space + mp` | Format current buffer now |

---

## 16. Diagnostics Panel (Trouble)

A panel showing all errors and warnings in your project, like VS Code's Problems tab.

| Key          | Action                                 |
| ------------ | -------------------------------------- |
| `Space + xx` | Toggle the diagnostics panel           |
| `Space + xb` | Show diagnostics for current file only |
| `Space + xl` | Location list                          |
| `Space + xq` | Quickfix list                          |

Inside the panel, press `Enter` on any item to jump to it.

---

## 17. Plugin Manager (Lazy)

Lazy.nvim manages all your plugins. It auto-updates in the background.

| Command         | Action                      |
| --------------- | --------------------------- |
| `:Lazy`         | Open the plugin manager UI  |
| `:Lazy sync`    | Update all plugins          |
| `:Lazy install` | Install any missing plugins |
| `:Lazy clean`   | Remove unused plugins       |

Inside the Lazy UI, press `?` for help.

---

## 18. LSP Server Manager (Mason)

Mason installs and manages language servers (what powers the code intelligence).

| Command                | Action                    |
| ---------------------- | ------------------------- |
| `:Mason`               | Open Mason UI             |
| `:MasonInstall <name>` | Install a specific server |

**Already installed:** TypeScript (`ts_ls`), Python (`pyright`), Lua (`lua_ls`), HTML, CSS, JSON, Tailwind, Bash.

To add support for a new language, open `:Mason`, find it in the list, and press `i` to install.

---

## 19. Which-Key — Forget Nothing

Press `Space` and wait 0.3 seconds. A popup shows every available `Space+` shortcut with descriptions. You never need to memorize everything — just press Space and look.

This works with other prefixes too — press `g` and wait to see all `g` keymaps.

---

## 20. Full Keymap Reference

### Leader key = `Space`

#### Files & Navigation

| Key          | Action                        |
| ------------ | ----------------------------- |
| `Space + e`  | Toggle file explorer          |
| `Space + ef` | Find current file in explorer |
| `Space + ff` | Find file                     |
| `Space + fg` | Live grep                     |
| `Space + fr` | Recent files                  |
| `Space + fb` | Switch buffer                 |
| `Space + fs` | Search word under cursor      |
| `Space + fh` | Search help                   |
| `Space + fd` | Find diagnostics              |
| `Space + ft` | Find TODOs                    |
| `Space + fc` | Find commands                 |

#### Editing

| Key          | Action                |
| ------------ | --------------------- |
| `Space + w`  | Save                  |
| `Space + q`  | Quit                  |
| `Space + mp` | Format buffer         |
| `Space + ca` | Code action           |
| `Space + rn` | Rename symbol         |
| `Space + d`  | Show line diagnostics |
| `Space + lf` | LSP format            |

#### Splits

| Key          | Action           |
| ------------ | ---------------- |
| `Space + sv` | Vertical split   |
| `Space + sh` | Horizontal split |
| `Space + se` | Equal splits     |
| `Space + sx` | Close split      |

#### Buffers

| Key          | Action          |
| ------------ | --------------- |
| `Shift+l`    | Next buffer     |
| `Shift+h`    | Previous buffer |
| `Space + bd` | Close buffer    |

#### Git

| Key          | Action         |
| ------------ | -------------- |
| `Space + lg` | LazyGit        |
| `Space + hs` | Stage hunk     |
| `Space + hr` | Reset hunk     |
| `Space + hp` | Preview hunk   |
| `Space + hb` | Blame line     |
| `Space + hd` | Diff this      |
| `]h` / `[h`  | Next/prev hunk |

#### Diagnostics

| Key          | Action               |
| ------------ | -------------------- |
| `Space + xx` | Diagnostics panel    |
| `Space + xb` | Buffer diagnostics   |
| `[d` / `]d`  | Prev/next diagnostic |

#### LSP Navigation

| Key  | Action            |
| ---- | ----------------- |
| `gd` | Go to definition  |
| `gD` | Go to declaration |
| `gr` | References        |
| `gi` | Implementation    |
| `gt` | Type definition   |
| `K`  | Hover docs        |

#### Terminal

| Key      | Action          |
| -------- | --------------- |
| `Ctrl+\` | Toggle terminal |

---

## Restoring from This Repo

If you break something and need to reset to the last known-good config:

```bash
cd ~/code/vim-config
./restore.sh
```

What it does:
1. Copies all config files from this repo into a temp directory first
2. If that succeeds, backs up your current `~/.config/nvim` to `~/.config/nvim.bak.<timestamp>`
3. Swaps the temp directory in as the new `~/.config/nvim`
4. If anything goes wrong during the copy, your existing config is left untouched

After running it, open nvim — Lazy will sync plugins automatically.

---

## Config Location

All config files live at `~/.config/nvim/`. The structure:

```
~/.config/nvim/
├── init.lua                        ← entry point
└── lua/shresth/
    ├── core/
    │   ├── options.lua             ← editor settings (line numbers, tabs, etc.)
    │   └── keymaps.lua             ← global keybindings
    ├── lazy.lua                    ← plugin manager bootstrap
    └── plugins/
        ├── colorscheme.lua         ← tokyonight theme
        ├── ui.lua                  ← lualine, bufferline, indent guides, which-key
        ├── nvim-tree.lua           ← file explorer
        ├── telescope.lua           ← fuzzy finder
        ├── treesitter.lua          ← syntax highlighting
        ├── lsp.lua                 ← LSP, Mason, autocomplete
        ├── editor.lua              ← autopairs, comments, surround, formatting
        ├── git.lua                 ← gitsigns, lazygit
        └── terminal.lua            ← toggleterm
```

To add a setting, edit the relevant file. To add a new plugin, create a new `.lua` file in `plugins/` that returns a plugin spec table.
