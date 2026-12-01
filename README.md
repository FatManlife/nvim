# Neovim configuration

A Neovim IDE setup for Kali Linux with language-server support, completion, project search, Git indicators, and relative line numbers. The theme uses warm yellow accents and a transparent editor background. In QTerminal, set the font to 15 pt and adjust transparency under **Preferences → Appearance**.

## Install on Kali Linux

This configuration targets Neovim 0.12 or newer and requires the Tree-sitter CLI 0.26.1 or newer for parser installation. Internet access is needed for the first launch.

```sh
sudo apt update
sudo apt install neovim git ripgrep tree-sitter-cli build-essential curl tar gzip unzip nodejs npm
nvim --version
tree-sitter --version
```

After the repository has been pushed to GitHub, clone it to a separate directory. If you already have the local checkout, run the copy commands from that checkout.

```sh
git clone https://github.com/FatManlife/nvim.git
cd nvim
```

Back up any existing `init.lua` and `lazy-lock.json` before replacing them. An existing `init.vim` must be moved aside for Neovim to use the new `init.lua`.

```sh
config_dir="${XDG_CONFIG_HOME:-$HOME/.config}/nvim"
mkdir -p "$config_dir"
cp -i init.lua lazy-lock.json "$config_dir/"
nvim
```

On first launch, wait for lazy.nvim to install the plugins and Mason to install the language servers. Restart Neovim after the downloads finish. The lockfile records plugin revisions. Use `:Lazy restore` to restore those revisions if needed.

| Command | Purpose |
| --- | --- |
| `:Lazy` | View plugins and installation progress |
| `:Lazy restore` | Restore the plugin versions in the lockfile |
| `:Mason` | View and manage language servers and tools |
| `:MasonInstall stylua ruff prettier` | Install the configured formatters for Lua, Python, and JavaScript/TypeScript |
| `:TSUpdate` | Update installed Tree-sitter parsers |
| `:checkhealth` | Check Neovim and plugin dependencies |
| `:LspInfo` | Check active language servers |

Mason is configured to install LuaLS, Pyright, Bash Language Server, TypeScript Language Server, and clangd. Some servers need a project root marker to attach. For C projects with custom compiler flags, clangd can read a `compile_commands.json` file.

## Plugins

| Plugin | Purpose |
| --- | --- |
| [lazy.nvim](https://github.com/folke/lazy.nvim) | Installs, loads, and updates plugins |
| [TokyoNight](https://github.com/folke/tokyonight.nvim) | Provides the base for the custom dark yellow theme |
| [Lualine](https://github.com/nvim-lualine/lualine.nvim) | Shows the editor mode and file information in the status line |
| [Oil](https://github.com/stevearc/oil.nvim) | Browses and edits directory contents in a buffer |
| [Telescope](https://github.com/nvim-telescope/telescope.nvim) | Finds files, text, buffers, diagnostics, and symbol references |
| [Plenary](https://github.com/nvim-lua/plenary.nvim) | Provides Lua utilities used by Telescope |
| [which-key](https://github.com/folke/which-key.nvim) | Shows available keys after a shortcut prefix |
| [Gitsigns](https://github.com/lewis6991/gitsigns.nvim) | Marks added, changed, and deleted lines in the gutter |
| [nvim-autopairs](https://github.com/windwp/nvim-autopairs) | Inserts matching brackets and quotes |
| [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter) | Installs parsers for syntax-aware highlighting |
| [Blink Completion](https://github.com/saghen/blink.cmp) | Provides completion, snippet expansion, and function signatures |
| [friendly-snippets](https://github.com/rafamadriz/friendly-snippets) | Supplies snippets for common languages |
| [Mason](https://github.com/mason-org/mason.nvim) | Installs and manages external developer tools |
| [mason-lspconfig](https://github.com/mason-org/mason-lspconfig.nvim) | Installs and enables the configured language servers |
| [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig) | Supplies language-server definitions for Neovim’s built-in LSP client |
| [Conform](https://github.com/stevearc/conform.nvim) | Runs external formatters and falls back to LSP formatting when available |

## Shortcuts

The leader key is **Space**. Press the keys in sequence and pause after **Space** to see available mappings.

| Mode | Keys | Action |
| --- | --- | --- |
| Insert | `jk` | Return to Normal mode |
| Normal | `Space e` | Open the Oil file explorer |
| Normal | `Space f f` | Find files |
| Normal | `Space f g` | Search text in the working directory with ripgrep |
| Normal | `Space f b` | Find open buffers |
| Normal | `Space f d` | Browse diagnostics |
| Normal | `Space d` | Show diagnostics for the current line |
| Normal | `gd` | Go to definition when a language server is attached |
| Normal | `grr` | Find symbol references when a language server is attached |
| Normal | `Space r n` | Rename a symbol when a language server is attached |
| Normal | `Space c a` | Show code actions when a language server is attached |
| Normal | `Space c f` | Format the current buffer |
| Insert | `Ctrl+Space` | Open the completion menu or toggle its documentation |
| Insert | `Ctrl+n` / `Ctrl+p` | Select the next or previous completion |
| Insert | `Ctrl+y` | Accept a completion |
| Insert | `Ctrl+e` | Close the completion menu |
| Insert | `Ctrl+k` | Toggle function signature help |

## Compile and run a standalone C file

Save the file with `:w`. If Neovim’s current directory is the source directory and the filename has no spaces, run:

```vim
:term gcc % -o %:r && ./%:r
```

For a command that works from any working directory and handles spaces in filenames, run:

```vim
:terminal cd %:p:h:S && gcc -Wall -Wextra -g %:t:S -o %:t:r:S && ./%:t:r:S
```

For `hello.c`, GCC produces `hello` in the source directory. The terminal runs it if compilation succeeds. For a project with a Makefile, run `:term make` from the project directory.
