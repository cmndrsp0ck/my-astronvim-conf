# Agent Guide for AstroNvim Configuration

This repository contains a user configuration for [AstroNvim](https://astronvim.com/), a Lua-based configuration for Neovim.

## Project Structure

- **`init.lua`**: Bootstrapper. Installs `lazy.nvim` and loads `lazy_setup` and `polish`. Avoid editing unless necessary.
- **`lua/lazy_setup.lua`**: Setup for `lazy.nvim`. Configures leader keys (`SPACE` and `,`).
- **`lua/polish.lua`**: Runs last. Use for custom autocommands, filetypes, and pure Lua logic that doesn't fit in plugins. Currently sets trailing-whitespace trimming, `yaml`/`yaml.ansible` detection, and extra filetype associations (e.g. `xsh` → `python`, `.jenkinsfile` → `groovy`).
- **`lua/plugins/`**: Plugin specifications — each plugin has its own file.
  - **`astrocore.lua`**: Core settings (vim options, keymaps, global features).
  - **`astrolsp.lua`**: LSP configuration (servers, formatting, mappings).
  - **`astroui.lua`**: UI configuration (icons, colorscheme defaults).
  - **`mason.lua`**: List of tools (LSPs, formatters, debuggers) to ensure are installed.
  - **`astrocommunity.lua`**: AstroCommunity pack imports. Currently active with `copilot-lua`.
  - **`user.lua`**: AstroNvim example overrides (autopairs, LuaSnip, dashboard header, etc.).
  - **`themes.lua`**: Colorscheme plugins (tokyonight, gruvbox, monokai, kanagawa, etc.).
  - **`auto-dark-mode-nvim.lua`**: Automatic dark/light mode switching.
  - Individual plugin files for all other plugins (see below).

### Plugin Files

| File | Plugin | Status |
|------|--------|--------|
| `ai-cli-nvim.lua` | `jeantimex/ai-cli.nvim` | Active |
| `claudecode-nvim.lua` | `coder/claudecode.nvim` | Active |
| `codecompanion-nvim.lua` | `olimorris/codecompanion.nvim` | Active |
| `codex-nvim.lua` | `johnseth97/codex.nvim` | Active |
| `conflict-marker-nvim.lua` | `cmndrsp0ck/conflict-marker.nvim` | Active |
| `copilot.lua` | `zbirenbaum/copilot.lua` | Active |
| `cursor-agent-nvim.lua` | `Sarctiann/cursor-agent.nvim` | Active |
| `diffbandit-nvim.lua` | `CoreyKaylor/diffbandit.nvim` | Active |
| `diffview-nvim.lua` | `sindrets/diffview.nvim` | Active |
| `git-conflict-nvim.lua` | `akinsho/git-conflict.nvim` | Active |
| `gitlab-nvim.lua` | `harrisoncramer/gitlab.nvim` | Active |
| `global-note-nvim.lua` | `backdround/global-note.nvim` | Active |
| `glow-nvim.lua` | `ellisonleao/glow.nvim` | Active |
| `jira-nvim.lua` | Jira integration | Active |
| `markdown-preview-nvim.lua` | Markdown preview | Active |
| `neo-tree-nvim.lua` | `nvim-neo-tree/neo-tree.nvim` | Active |
| `none-ls.lua` | `nvimtools/none-ls.nvim` | Active |
| `nvim-surround.lua` | `kylechui/nvim-surround` | Active |
| `pi-nvim.lua` | Pi terminal splits / session picker | Active |
| `sniprun.lua` | `michaelb/sniprun` | Active |
| `todo-comments-nvim.lua` | `folke/todo-comments.nvim` | Active |
| `treesitter.lua` | Treesitter configuration | Active |
| `treesj.lua` | `Wansmer/treesj` | Active |
| `undotree.lua` | `mbbill/undotree` | Active |
| `chatgpt-nvim.lua` | `jackMort/ChatGPT.nvim` | **Disabled** |
| `codock-nvim.lua` | `gitsang/codock.nvim` | **Disabled** |
| `conflict-marker-vim.lua` | `rhysd/conflict-marker.vim` | **Disabled** |
| `opencode-nvim.lua` | `nickjvandyke/opencode.nvim` | **Disabled** |

> **Disabling a plugin**: Add `if true then return {} end` as the first line of its file.

## Key Patterns & Conventions

### Configuration
- **Language**: Lua.
- **Plugin Manager**: `lazy.nvim`.
- **LSP/Tool Manager**: `mason.nvim`.
- **Options**: Set vim options (e.g., `vim.opt.relativenumber`) in `lua/plugins/astrocore.lua` under `opts.options`.
- **Keymaps**: Define keymaps in `lua/plugins/astrocore.lua` under `opts.mappings`, or inline in the plugin's own file.
- **Which-key groups**: When a plugin defines multiple `<leader>` subcommands (e.g. `diffbandit-nvim`), register a named which-key group via `wk.add({ { "<leader>xx", group = "Name" } })` inside the plugin's `init` function (not `config`), so the group label shows even before the plugin lazy-loads.
- **Treesitter**: `lua/plugins/treesitter.lua` lists parsers explicitly in `ensure_installed` (kept in sync with locally installed parsers); add new languages there when needed.
- **Formatting**:
  - **Lua**: Configured to use `stylua` (via `mason.lua`).
  - **Format on Save**: Controlled in `lua/plugins/astrolsp.lua`. Enabled globally, with overrides (e.g., disabled for YAML).

### AI Plugins (`<leader>a` prefix)
- **`claudecode-nvim`** (`<leader>ac`): Claude Code agent integration via `coder/claudecode.nvim`. Toggle, focus, resume, model selection, buffer/selection add, diff accept/deny.
- **`codecompanion-nvim`**: Gemini/Anthropic via `olimorris/codecompanion.nvim`.
- **`codex-nvim`**: OpenAI Codex via `johnseth97/codex.nvim` (`:Codex`, `:CodexToggle`).
- **`copilot.lua`**: GitHub Copilot via `zbirenbaum/copilot.lua` (also imported as AstroCommunity pack).
- **`cursor-agent-nvim`**: Cursor-style agent via `Sarctiann/cursor-agent.nvim`.
- **`ai-cli-nvim`**: AI CLI integration via `jeantimex/ai-cli.nvim`.

### Git Plugins
- **`conflict-marker-nvim`**: Fork at `cmndrsp0ck/conflict-marker.nvim` for merge conflict navigation.
- **`diffbandit-nvim`**: `CoreyKaylor/diffbandit.nvim` for side-by-side file/git diffs with staging. Commands: `:DiffBanditGit`, `:DiffBanditGitCurrent`, `:DiffBanditCommitPanel`. Keys: `<leader>gdb/gdc/gdp`.
- **`git-conflict-nvim`**: `akinsho/git-conflict.nvim` for conflict highlighting.
- **`diffview-nvim`**: `sindrets/diffview.nvim` for side-by-side diff/history views.
- **`gitlab-nvim`**: `harrisoncramer/gitlab.nvim` for GitLab MR workflows.

### Notes & Tasks
- **`global-note-nvim`**: `backdround/global-note.nvim` for project/branch-specific notes. Supports sending selections to notes and toggle-maximize.
- **`jira-nvim`**: Requires `JIRA_BASE_URL`, `JIRA_EMAIL`, `JIRA_API_TOKEN` env vars.

### Themes
- **`themes.lua`**: Declares colorscheme plugins (tokyonight, darkplus, nightfox, gruvbox, monokai, tender, kanagawa).
- **`auto-dark-mode-nvim.lua`**: `f-person/auto-dark-mode.nvim` switches between `monokai_pro` (dark) and `gruvbox` (light) based on system setting.

### Hardcoded Paths
- **Python**: `python3_host_prog` is set to `~/.pyenv/versions/neovim/bin/python` in `astrocore.lua`. Adjust for different environments.

## Essential Commands

| Command | Description |
|---------|-------------|
| `:Lazy` | Open plugin manager UI |
| `:Mason` | Open tool manager UI |
| `:LspInfo` | Check LSP status |
| `:AstroUpdate` | Update AstroNvim and plugins |
| `:checkhealth` | Run health checks |

## Development

- **Lockfile**: `lazy-lock.json` is ignored in `.gitignore`; plugin state is not pinned in the repo.
- **Linting**: `selene.toml` and `.luarc.json` are present for Lua linting.
- **Formatting**: Run `stylua .` to format Lua code (requires `stylua` installed).
- **Safety**:
  - **Do not** edit `init.lua` unless bootstrapping changes are required.
  - **Do not** enable disabled plugins without checking for conflicts with active ones.

## Common Tasks

- **Adding a Plugin**: Create a new file in `lua/plugins/` (preferred) or add to an existing file. Return a table following `lazy.nvim` spec.
- **Disabling a Plugin**: Add `if true then return {} end` as the first line of its plugin file.
- **Changing Keymaps**: Edit `lua/plugins/astrocore.lua` → `mappings` table, or add keys inline in the plugin spec.
- **Adding an LSP**: Add the server name to `ensure_installed` in `lua/plugins/mason.lua`, and optionally configure in `lua/plugins/astrolsp.lua`.
- **Adding a Theme**: Add the plugin to `lua/plugins/themes.lua`; configure switching in `auto-dark-mode-nvim.lua`.
