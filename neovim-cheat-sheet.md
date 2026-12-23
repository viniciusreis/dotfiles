# Neovim cheat sheet

Dec 14, 2026 · @Vinicius

Leader is `<Space>`. Press it and wait 400ms — which-key shows everything.

## Core and windows

| Key | Action |
| --- | --- |
| `jk` | Escape (insert mode) |
| `<C-h>` `<C-j>` `<C-k>` `<C-l>` | Move between windows |
| `<C-Up>` `<C-Down>` | Resize height |
| `<C-Left>` `<C-Right>` | Resize width |
| `<leader>sv` / `<leader>sh` | Split vertical / horizontal |
| `<leader>se` | Equalise splits |
| `<leader>sx` | Close split |
| `<leader>sm` | Maximise toggle |
| `<S-l>` / `<S-h>` | Next / previous buffer |
| `<leader>bd` | Delete buffer |
| `<leader>to` `<leader>tx` `<leader>tn` `<leader>tp` | Tab open, close, next, previous |
| `<leader>nh` | Clear search highlight |
| `<leader>+` / `<leader>-` | Increment / decrement number |
| `<leader>?` | Buffer-local keymaps |

## Files and search

Telescope owns search; Snacks owns the file tree.

| Key | Action |
| --- | --- |
| `<leader>sf` | Search files |
| `<leader>sg` | Live grep |
| `<leader>sw` | Grep word under cursor |
| `<leader>s/` | Live grep in open files only |
| `<leader>/` | Fuzzy find in current buffer |
| `<leader><leader>` | Open buffers |
| `<leader>s.` | Recent files |
| `<leader>sr` | Resume last search |
| `<leader>sk` | Search keymaps |
| `<leader>sp` | Search help |
| `<leader>sd` | Search diagnostics |
| `<leader>ss` | Telescope builtins |
| `<leader>sn` | Search Neovim config files |
| `<leader>gf` | Search git files |
| `<leader>pv` | File explorer (Snacks) |
| `<leader>.` | Scratch buffer |

## Code intelligence

Buffer-local, active only where a language server is attached.

| Key | Action |
| --- | --- |
| `gd` | Go to definition (Telescope) |
| `gD` | Go to declaration |
| `gr` | References (Telescope) |
| `gI` | Implementations |
| `<leader>D` | Type definition |
| `<leader>ds` | Document symbols |
| `<leader>ws` | Workspace symbols |
| `<leader>rn` | Rename symbol |
| `<leader>ca` | Code action |
| `<leader>cf` | Format buffer |
| `<leader>ci` | Incoming calls (who calls this) |
| `<leader>co` | Outgoing calls |
| `<leader>ct` / `<leader>cT` | Subtypes / supertypes |
| `<leader>ch` | Toggle inlay hints |
| `<F4>` | Switch source / header (clangd only) |
| `[d` / `]d` | Previous / next diagnostic |
| `<leader>e` | Diagnostic float |

### Neovim built-ins you did not configure

These ship with Neovim 0.11+ and work wherever an LSP is attached.

| Key | Action |
| --- | --- |
| `K` | Hover documentation |
| `<C-S>` (insert) | Signature help |
| `gO` | Document symbols |
| `grx` | Run code lens |

Because `gr` is mapped above, the other `gr`-prefixed defaults (`gra`, `gri`, `grn`, `grt`, `grx`) pause for `timeoutlen` before firing. Renaming `gr` to `grr` would remove that pause.

## Diagnostics

| Key | Action |
| --- | --- |
| `<leader>xx` | All diagnostics (workspace) |
| `<leader>xX` | Diagnostics, this buffer |
| `<leader>xs` | Symbols outline |
| `<leader>xr` | LSP references panel |
| `<leader>xl` | Location list |
| `<leader>xq` | Quickfix list |
| `<leader>xt` | TODO comments |

## Git

| Key | Action |
| --- | --- |
| `]h` / `[h` | Next / previous hunk |
| `<leader>gs` | Stage hunk (works in visual mode too) |
| `<leader>gr` | Reset hunk (visual mode too) |
| `<leader>gS` / `<leader>gR` | Stage / reset whole buffer |
| `<leader>gp` | Preview hunk |
| `<leader>gu` | Undo stage hunk |
| `<leader>gb` | Toggle line blame |
| `dih` `vih` `yih` | Operate on a hunk as a text object |
| `<leader>gd` | Diffview: working tree |
| `<leader>gD` | Close Diffview |
| `<leader>gh` / `<leader>gH` | File history / repo history |
| `<leader>gl` | Lazygit |
| `<leader>gB` | Open in browser |
| `<leader>gf` | Search git files (Telescope) |

Stage-hunk then reset-hunk is the pattern for accepting part of an agent's changes: keep the hunks you want, throw away the rest.

## Build, run and test

| Key | Action |
| --- | --- |
| `<leader>mg` | Generate (configure) |
| `<leader>mb` | Build |
| `<leader>mr` | Run |
| `<leader>md` | Debug |
| `<leader>mt` | Run tests (ctest) |
| `<leader>ms` | Select build target |
| `<leader>ml` | Select launch target |
| `<leader>mv` | Select build type |
| `<leader>mc` | Clean |

Build directory resolves to `../build/<project>` from the source root, so `~/workspace/cppdemo` builds into `~/workspace/build/cppdemo`. Saving `CMakeLists.txt` regenerates automatically, which keeps `compile_commands.json` fresh for clangd.

## Debugging

The usual entry point is `<leader>ml` to pick a launch target, then `<leader>md`.

| Key | Function key | Action |
| --- | --- | --- |
| `<leader>db` | `<F9>` | Toggle breakpoint |
| `<leader>dB` |  | Conditional breakpoint |
| `<leader>dp` |  | Log point |
| `<leader>dc` | `<F5>` | Continue / start |
| `<leader>do` | `<F10>` | Step over |
| `<leader>di` | `<F11>` | Step into |
| `<leader>dO` | `<S-F11>` | Step out |
| `<leader>dt` | `<S-F5>` | Terminate |
| `<leader>du` |  | Toggle debug UI |
| `<leader>dr` |  | Open REPL |
| `<leader>dl` |  | Re-run last |
| `<leader>de` |  | Evaluate expression (visual mode too) |

Two adapters are installed. `codelldb` is wired to `<leader>md` and generally shows STL containers better on Linux; `cppdbg` (gdb) is available from the `<leader>dc` configuration list. Switch the default by changing `type` in `cmake_dap_configuration`.

Breakpoint signs: `●` normal, `◆` conditional or log point, `▶` current line, `○` rejected.

## Completion and snippets

| Key | Action |
| --- | --- |
| `<C-Space>` | Trigger completion |
| `<C-n>` / `<C-p>` | Next / previous item |
| `<C-y>` | Confirm selection |
| `<C-b>` / `<C-f>` | Scroll docs |
| `<Tab>` / `<S-Tab>` | Next / previous snippet placeholder |
| `<C-S>` | Signature help (Neovim built-in) |

The right-hand column of each menu entry names its source: `[LSP]`, `[Snip]`, `[Path]`, `[Emmet]`. For signature help use `<C-S>`, a Neovim built-in, which shows the signature in a float with the current parameter highlighted.

Accepting a C++ function completion inserts placeholder arguments, because clangd runs with `--function-arg-placeholders`.

## Claude Code, sessions and misc

| Key | Action |
| --- | --- |
| `<leader>ac` | Toggle Claude |
| `<leader>af` | Focus Claude |
| `<leader>ar` / `<leader>aC` | Resume / continue session |
| `<leader>am` | Select model |
| `<leader>ab` | Add current buffer as context |
| `<leader>as` | Send selection (visual), or add file from explorer |
| `<leader>aa` | Accept proposed diff |
| `<leader>ad` | Deny proposed diff |
| `<leader>aX` | Close all pending diffs |
| `<leader>aq` | Status |

`<leader>aa` and `<leader>ad` are the two you will use most.

| Key | Action |
| --- | --- |
| `<leader>u` | Undotree |
| `<leader>qs` | Restore session for this directory |
| `<leader>ql` | Restore last session |
| `<leader>qd` | Do not save this session |
| `<leader>nd` | Dismiss notifications |
| `<leader>nl` | Notification history |
| `[c` | Jump to enclosing scope |

`<leader>nl` is the first place to look when something fails to load: lazy reports import errors as notifications that dismiss after three seconds.

## Config layout

```
~/dotfiles/                     git repo of GNU Stow packages
├── install.sh                  ./install.sh [pkg ...]
├── nvim/dot-config/nvim/       ->  ~/.config/nvim
├── hypr/dot-config/hypr/       ->  ~/.config/hypr
├── alacritty, tmux, waybar, wofi
└── zsh/dot-zshrc               ->  ~/.zshrc

~/.config/nvim/                 (a symlink into the repo)
├── init.lua                    four requires, nothing else
├── lua/config/*.lua            your settings; you require these
├── lua/lazy_plugins/*.lua      one plugin spec per file; lazy imports the folder
└── after/lsp/<server>.lua      per-server LSP settings; wins over nvim-lspconfig
```

`lua/config/lsp.lua` is the single list of which servers and tools exist. Add a server name there and mason installs it and lspconfig enables it. Its settings go in `after/lsp/<name>.lua`.

Everything under `~/.config` is a symlink into `~/dotfiles`, created with `stow --dotfiles`. Edit the files in place as usual — you are editing the repo. The `dot-` prefix in a package becomes a literal dot in the target, and the package directory name itself is dropped.

### Per-project files

These live in the repo, not in Neovim, so they travel with the code.

| File | Purpose |
| --- | --- |
| `.clangd` | Points clangd at the out-of-source build tree |
| `.clang-tidy` | Lint rules clangd enforces |
| `.clang-format` | Style conform applies on save |
| `.nvim.lua` | Project-local Neovim config; needs `vim.o.exrc = true` |

`.nvim.lua` is the hook for the apptainer work later: it can override clangd's `cmd` for one project without the main config knowing about containers.

### Useful commands

| Command | Purpose |
| --- | --- |
| `:checkhealth vim.lsp` | Attached clients, root dirs, enabled configs |
| `:checkhealth vim.deprecated` | Plugins using removed APIs |
| `:ConformInfo` | Which formatter runs on this buffer |
| `:Mason` | Installed servers and tools |
| `:Lazy` | Plugin state and errors |
| `:FormatOff` / `:FormatOn` | Suspend format-on-save (`!` for buffer only) |
| `clangd --check=<file>` | Diagnose clangd outside Neovim |

## Open items

- [ ] Push the dotfiles repo. Nothing is off-machine yet, which was the point of building it.
- [ ] Test the restore before trusting it: clone into a throwaway `HOME` and run `install.sh`. Most dotfiles repos have one thing that only breaks on a clean machine.
- [ ] `<leader>xl` is mapped twice — `keymaps.lua` (diagnostic loclist) and `trouble.lua`. Lazy’s mapping is created second and wins, so the `keymaps.lua` line is dead code with a misleading description.
- [ ] lazydev.nvim not installed. lua\_ls has no Neovim API types while editing the config, so `vim.apo` reads as valid.
- [ ] `~/.zsh_secrets` (mode 600) for the codecompanion API key, sourced from `dot-zshrc`. The dotfiles repo is public.
- [ ] Delete `~/config-old` once nothing turns out to be missing.
- [ ] `lua/config/lsp.lua` still carries the old version commented out at the bottom, including the apptainer `cmd` block.
- [ ] Fifteen language servers installed for three languages in use.
- [ ] `~/.config/clangd/config.yaml` is a Qt Creator leftover applying `UnusedIncludes: Strict` globally.
- [ ] nvim-cmp and `cmp_luasnip` call APIs removed in Neovim 0.14 and 1.0. Migrating to blink.cmp would clear both; not urgent.

### Still to configure

Python (pyright plus ruff and debugpy), React (TypeScript, ESLint, Prettier, Tailwind), and the provider-agnostic AI layer — `codecompanion.nvim` or `opencode.nvim` alongside the existing Claude Code integration.
