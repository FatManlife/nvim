# Neovim configuration

A Neovim IDE setup for Linux with language-server support, completion, project search, Git indicators, and relative line numbers. The theme uses warm yellow accents and a transparent editor background. In QTerminal, set the font to 15 pt and adjust transparency under **Preferences → Appearance**.

## Install dependencies

This configuration targets Neovim 0.12 or newer and requires the Tree-sitter CLI 0.26.1 or newer for parser installation. Internet access is needed for the first launch.

### Kali Rolling

```sh
sudo apt update
sudo apt install neovim git ripgrep tree-sitter-cli build-essential curl tar gzip unzip nodejs npm
```

### Debian, Ubuntu, and Linux Mint

```sh
sudo apt update
sudo apt install git ripgrep build-essential curl tar gzip unzip nodejs npm
apt-cache policy neovim tree-sitter-cli
```

Install each package that meets the version requirements above with `sudo apt install neovim` or `sudo apt install tree-sitter-cli`. Use the upstream instructions below for either missing or older package.

### Fedora Workstation

```sh
sudo dnf install neovim tree-sitter-cli git ripgrep gcc gcc-c++ make curl tar gzip unzip nodejs npm
```

### Arch Linux

```sh
sudo pacman -Syu neovim tree-sitter-cli git ripgrep base-devel curl tar gzip unzip nodejs npm
```

### Check versions and install upstream releases if needed

```sh
nvim --version
tree-sitter --version
```

If your distribution ships an older Neovim, install the official Linux archive for your architecture. This example uses x86-64. For AArch64, change `x86_64` to `arm64`. [Neovim installation guide](https://neovim.io/doc/install/)

```sh
mkdir -p "$HOME/.local/opt"
archive_dir=$(mktemp -d)
curl -fL https://github.com/neovim/neovim/releases/latest/download/nvim-linux-x86_64.tar.gz \
  -o "$archive_dir/nvim.tar.gz" &&
  tar -xzf "$archive_dir/nvim.tar.gz" -C "$HOME/.local/opt"
export PATH="$HOME/.local/opt/nvim-linux-x86_64/bin:$PATH"
```

If Tree-sitter CLI is missing or too old, download the Linux CLI archive for your architecture from an upstream 0.26.x release at or above 0.26.1. Extract the archive, then install the extracted `tree-sitter` executable from its directory. [Tree-sitter releases](https://github.com/tree-sitter/tree-sitter/releases)

```sh
install -Dm755 tree-sitter "$HOME/.local/bin/tree-sitter"
export PATH="$HOME/.local/bin:$PATH"
```

Add the relevant `export PATH` lines to your shell startup file, such as `~/.zshrc` or `~/.bashrc`, and check both versions again.

## Install the configuration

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

## Useful commands

### In Neovim

| Command | Purpose |
| --- | --- |
| `:w` / `:wq` | Save the current file / save and close the window |
| `:q` / `:qa` | Close the current window / quit Neovim |
| `:e path/to/file` | Open a file |
| `:pwd` / `:cd path/to/project` | Show or change the working directory |
| `:split` / `:vsplit` | Split the current window horizontally or vertically |
| `:ls` / `:bnext` / `:bprevious` | List buffers or move between them |
| `:term` | Open a terminal. Press `Ctrl+\` then `Ctrl+n` to return to Normal mode |
| `:help topic` | Open Neovim help for a topic or command |
| `:messages` | Review startup messages and errors |
| `:Lazy` | View plugins and installation progress |
| `:Lazy update` | Update plugins and record their revisions in the active lockfile |
| `:Lazy restore` | Restore the plugin versions in the lockfile |
| `:Mason` | View and manage language servers and tools |
| `:MasonInstall stylua ruff prettier` | Install the configured formatters for Lua, Python, and JavaScript/TypeScript |
| `:TSInstall c` | Install the C syntax parser manually |
| `:TSUpdate` | Update installed Tree-sitter parsers |
| `:checkhealth` | Check Neovim and plugin dependencies |
| `:LspInfo` | Check active language servers |

Mason is configured to install LuaLS, Pyright, Bash Language Server, TypeScript Language Server, and clangd. Some servers need a project root marker to attach. For C projects with custom compiler flags, clangd can read a `compile_commands.json` file.

### In the repository

| Command | Purpose |
| --- | --- |
| `git status` | Check the current branch and working tree |
| `git log --oneline` | List commits with short hashes and subjects |
| `git log --all --oneline --graph --decorate` | View the history across branches |
| `git show <commit>` | Inspect the changes in a commit |
| `git diff` | Review unstaged changes |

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

### Browse and search

- `Space e` opens Oil. Press `Enter` to open a file or folder, `-` to go up a folder, and `Ctrl+c` to close Oil.
- In Oil, press the backtick key (`` ` ``) to set the working directory to the displayed folder. Use `:pwd` to check it.
- `Space f f` finds files and `Space f g` searches file contents in the working directory.
- `Ctrl+6` switches to the previous file. Use `/text` to search within the current file and `n` / `N` to move between matches.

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
