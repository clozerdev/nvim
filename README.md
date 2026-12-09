<h1 align="center">Clozer Neovim Dots</h1>

A modular, LSP-first Neovim configuration written in Lua, built for Neovim 0.12. Native editor features where practical, plugins where they improve the workflow, and centralized maintenance through Lazy and Mason.

![Neovim](https://img.shields.io/badge/Neovim-0.12.x-57A143?style=flat-square&logo=neovim&logoColor=white)
![Lua](https://img.shields.io/badge/Lua-Configuration-2C2D72?style=flat-square&logo=lua&logoColor=white)
![Theme](https://img.shields.io/badge/Theme-Catppuccin_Mocha-cba6f7?style=flat-square)

## ✨ Features

- 🧠 **Native LSP and completion:** automatic suggestions, fuzzy matching, Nerd Font icons, completion kinds, documentation, snippets, signature help and global inlay hints. No `nvim-cmp` dependency.
- 📦 **Centralized tooling:** Lazy manages plugins and their lockfile; Mason installs and updates language servers and manually selected external tools.
- 🌳 **Tree-sitter:** the rewritten `main` branch, automatic parser installation, native syntax highlighting and query-based indentation where supported.
- 🎨 **Appearance:** transparent Catppuccin Mocha, Lualine, minimalist Bufferline, an adaptive Gengar dashboard and Fidget LSP progress.
- 🔍 **Navigation:** Telescope with native FZF sorting and `vim.ui.select` integration, plus Neo-tree with Git status, diagnostics and filesystem watching.
- 🧹 **Formatting:** Conform with format-on-save, manual formatting and LSP fallback.

## 📋 Requirements

- Neovim 0.12.x (developed against 0.12.7).
- Git 2.19+ and network access for the initial installation.
- Tree-sitter CLI 0.26.1+, a C compiler, `make`, `curl` and `tar`.
- `ripgrep` for Telescope live grep; `fd` recommended for file discovery.
- A Nerd Font configured in the terminal for icons and Powerline separators.
- Language-specific runtimes and tools as needed (for example, Rust and Cargo, Python, or Node.js).

On openSUSE Tumbleweed, install the common system dependencies:

```sh
sudo zypper install neovim git tree-sitter gcc make curl tar ripgrep fd
```

Check `nvim --version` and `tree-sitter --version` before launching. Package availability and versions depend on your distribution and repositories.

## 🚀 Installation

Place the contents of this configuration directory in `${XDG_CONFIG_HOME:-$HOME/.config}/nvim`. Back up any existing configuration first. If this directory is managed by a dotfiles manager, deploy it through that manager instead.

For example, from a checkout containing this README and `init.lua`, **only if the destination does not already exist**:

```sh
config_dir="${XDG_CONFIG_HOME:-$HOME/.config}/nvim"
mkdir -p "$(dirname "$config_dir")"
mkdir "$config_dir" && cp -a init.lua lua lazy-lock.json .gitignore README.md "$config_dir/"
nvim
```

Lazy bootstraps itself and installs missing plugins. Mason-LSPConfig requests the default language servers, while Tree-sitter installs the configured parsers asynchronously. Reopen files once parser installation finishes. To restore plugin revisions from the committed lockfile, use `:Lazy restore` (keep the original lockfile if you need to restore it after a first launch).

To test the configuration independently of an existing Neovim profile, copy it to `~/.config/nvim-012` (or the corresponding XDG configuration directory) and launch it with:

```sh
NVIM_APPNAME=nvim-012 nvim
```

This separates configuration, data, state and cache directories, but does not select a different Neovim binary.

## 📂 Structure

```text
nvim/
├── .gitignore
├── README.md
├── init.lua
├── lazy-lock.json
└── lua/
    ├── config/
    │   ├── init.lua
    │   ├── options.lua
    │   ├── keymaps.lua
    │   ├── lazy.lua
    │   ├── lsp.lua
    │   ├── completion.lua
    │   ├── treesitter.lua
    │   └── plugins/
    │       └── dashboard.lua
    └── plugins/
        ├── bufferline.lua
        ├── colorscheme.lua
        ├── dashboard.lua
        ├── fidget.lua
        ├── formatting.lua
        ├── lsp.lua
        ├── lualine.lua
        ├── neo-tree.lua
        ├── telescope.lua
        └── treesitter.lua
```

`lua/config/` contains editor behavior and native integrations. `lua/plugins/` contains Lazy plugin specifications. The dashboard implementation lives separately under `lua/config/plugins/` to keep its artwork and layout out of the plugin specification.

## 🧠 Language support

### 🔌 LSP

The following servers are requested automatically by Mason-LSPConfig:

| Language | LSP configuration | Mason package |
| --- | --- | --- |
| C / C++ | `clangd` | `clangd` |
| Lua | `lua_ls` | `lua-language-server` |
| Rust | `rust_analyzer` | `rust-analyzer` |

Additional compatible servers installed via Mason are automatically enabled. Externally managed servers can be enabled explicitly with `vim.lsp.enable()`.

Signature help is available in Insert and Select mode with `Ctrl+s`. The floating window prefers the area above the cursor and uses a higher z-index than the completion menu. Its actual placement depends on available screen space and the server response.

### 💡 Completion

Completion is handled by Neovim itself, using LSP omnifunc and words from the current buffer. Path completion is available on demand with `Ctrl+x Ctrl+f`.

### 🌳 Tree-sitter

Automatically requested parsers: `bash`, `c`, `cpp`, `css`, `html`, `json`, `latex`, `lua`, `markdown`, `markdown_inline`, `meson`, `python`, `rust`, `toml`, `xml`, `yaml`.

Highlighting is enabled for the corresponding configured filetypes. Tree-sitter indentation is enabled when an `indents` query exists; folding remains indentation-based.

### 🧹 Formatting

Conform formats on save with a 1000 ms timeout and falls back to LSP formatting where available. Formatters must be installed separately; their configuration does not install them automatically.

| Filetypes | Formatter |
| --- | --- |
| C, C++ | `clang-format` |
| Lua | `stylua` |
| Rust | `rustfmt` |
| Python | `black` |
| Shell | `shfmt` |
| JavaScript, TypeScript, JSX, TSX, HTML, CSS, Markdown, JSON, YAML | `prettierd`, then `prettier` if unavailable |

Install the configured external tools through Mason as needed:

```vim
:MasonInstall clang-format stylua black shfmt prettierd prettier
```

For a Rustup-managed toolchain, install `rustfmt` separately:

```sh
rustup component add rustfmt
```

Use `:ConformInfo` to inspect available formatters for the current buffer. To format the entire Lua configuration, run `stylua .` from the configuration directory (use the full path to Mason's `stylua` executable if it is not on your shell's `PATH`).

## ⌨️ Keymaps

The leader and local leader are both `Space`. The following tables list the configured mappings rather than every default Neovim mapping.

### ⚙️ General

| Key | Mode | Action |
| --- | --- | --- |
| `Ctrl+n` / `Ctrl+p` | Normal | Next / previous buffer |
| `<leader>bx` | Normal | Close buffer |
| `<leader>bd` | Normal | Delete all buffers |
| `<` / `>` | Visual | Indent and retain selection |
| `<leader>fm` | Normal / Visual | Format buffer or selection where supported |

### 💻 LSP and completion

| Key | Mode | Action |
| --- | --- | --- |
| `gd` | Normal | Definitions |
| `gt` | Normal | References |
| `gi` | Normal | Implementations |
| `gy` | Normal | Type definitions |
| `ga` | Normal | Code actions |
| `K` | Normal | Hover documentation |
| `Ctrl+s` | Insert / Select | Signature help |
| `<leader>rn` | Normal | Rename symbol |
| `<leader>ls` | Normal | Document symbols |
| `<leader>lw` | Normal | Workspace symbols |
| `<leader>ih` | Normal | Toggle global inlay hints |
| `gp` | Normal | Diagnostics in quickfix |
| `Ctrl+o` | Insert | Confirm completion (first item if none selected); otherwise normal Insert-mode behavior |

Native completion controls: `Ctrl+n` / `Ctrl+p` select items, `Ctrl+y` confirms and `Ctrl+e` cancels. Native `[d` / `]d` navigate diagnostics.

### 🔍 Navigation

| Key | Action |
| --- | --- |
| `<leader>ff` | Find files |
| `<leader>fg` | Live grep |
| `<leader>fb` | Find buffers |
| `<leader>fr` | Search current buffer |
| `<leader>fh` | Help tags |
| `<leader>fo` | Recent files |
| `<leader>fs` | Git status |
| `<leader>fc` | Git commits |
| `<leader>fd` | Diagnostics picker |
| `<leader>cs` | Colorscheme picker |
| `<leader>nt` | Toggle Neo-tree |
| `<leader>nf` | Focus Neo-tree |
| `<leader>nr` | Reveal current file in Neo-tree |

Inside Neo-tree, `Ctrl+o` opens the selected item. Dotfiles and Git-ignored files are hidden by default. The dashboard provides shortcuts `f`, `r`, `g` and `q` for file search, recent files, text search and quit.

## 🛠️ Maintenance

| Command | Purpose |
| --- | --- |
| `:Lazy` | Plugin manager |
| `:Lazy update` | Update plugins |
| `:Lazy sync` | Install, clean and update plugins |
| `:Lazy restore` | Restore locked plugin revisions |
| `:Lazy profile` | Inspect plugin load times |
| `:Mason` | Manage language servers and external tools; `U` updates installed packages |
| `:MasonUpdate` | Refresh the Mason package registry |
| `:TSUpdate` | Update Tree-sitter parsers |
| `:InlayHintsToggle` | Toggle inlay hints globally |
| `:FormatToggle` | Toggle global format-on-save |
| `:FormatToggle!` | Toggle format-on-save for the current buffer |
| `:ConformInfo` | Inspect formatter status |
| `:checkhealth` | Check the environment |
| `:restart` | Restart Neovim |

Tree-sitter also runs `:TSUpdate` through Lazy's build hook when its plugin is updated. Keep `lazy-lock.json` under version control. It pins plugin revisions, not Mason tool versions, system dependencies or the Neovim executable.

## 📦 Plugins

18 entries in the current lockfile, including transitive dependencies.

| Area | Plugins |
| --- | --- |
| Management | [lazy.nvim](https://github.com/folke/lazy.nvim) |
| LSP | [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig), [mason.nvim](https://github.com/mason-org/mason.nvim), [mason-lspconfig.nvim](https://github.com/mason-org/mason-lspconfig.nvim) |
| Syntax | [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter) |
| Appearance | [Catppuccin](https://github.com/catppuccin/nvim), [Lualine](https://github.com/nvim-lualine/lualine.nvim), [Bufferline](https://github.com/akinsho/bufferline.nvim), [Alpha](https://github.com/goolord/alpha-nvim), [Fidget](https://github.com/j-hui/fidget.nvim), [Web Devicons](https://github.com/nvim-tree/nvim-web-devicons) |
| Navigation | [Telescope](https://github.com/nvim-telescope/telescope.nvim), [FZF Native](https://github.com/nvim-telescope/telescope-fzf-native.nvim), [UI Select](https://github.com/nvim-telescope/telescope-ui-select.nvim), [Neo-tree](https://github.com/nvim-neo-tree/neo-tree.nvim) |
| Formatting | [Conform](https://github.com/stevearc/conform.nvim) |
| Shared libraries | [Plenary](https://github.com/nvim-lua/plenary.nvim), [Nui](https://github.com/MunifTanjim/nui.nvim) |
