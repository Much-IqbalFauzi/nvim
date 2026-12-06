# Neovim configuration

A modular Neovim 0.12+ configuration managed by
[lazy.nvim](https://github.com/folke/lazy.nvim). It is set up for C/C++, C#,
Go, Godot/GDScript, JavaScript/TypeScript, Lua, Rust, and Swift development.

## Features

- Catppuccin Mocha with a transparent background
- Telescope with native FZF sorting and project-root detection
- Neo-tree file, buffer, and Git explorer
- Treesitter highlighting
- Native Neovim LSP configuration
- Roslyn language-server integration for C# and Razor
- Blink completion with LSP, path, snippet, and buffer sources
- Friendly Snippets plus custom TypeScript and React snippets
- Conform formatting and ESLint fix-on-save
- Autopairs and automatic HTML/JSX tag handling
- Gitsigns with hunks, staged signs, word diff, and inline blame
- Lualine with diagnostics and animated LSP progress
- Which-Key and indentation guides
- Persistent undo and system clipboard integration

Exact plugin revisions are recorded in `lazy-lock.json`.

## Structure

```text
init.lua
lua/
├── config/
│   ├── options.lua
│   ├── keymaps.lua
│   └── lazy.lua
└── plugins/
    ├── colorscheme.lua
    ├── completion.lua
    ├── editing.lua
    ├── format.lua
    ├── gitsigns.lua
    ├── indent.lua
    ├── lsp.lua
    ├── lualine.lua
    ├── neo-tree.lua
    ├── roslyn.lua
    ├── telescope.lua
    ├── treesitter.lua
    └── which-key.lua
snippets/
```

## Installation

Back up an existing configuration, then place this directory at
`~/.config/nvim`:

```bash
mv ~/.config/nvim ~/.config/nvim.backup
```

Install the common macOS dependencies:

```bash
brew install neovim git ripgrep fd tree-sitter llvm cmake ninja make
```

A Nerd Font is recommended for icons. Start Neovim and synchronize plugins:

```vim
:Lazy sync
```

Check the installation with:

```vim
:checkhealth
:checkhealth vim.lsp
```

Lazy.nvim installs Neovim plugins, but it does not install the external
language-server and formatter executables described below.

## Language support

### C and C++

The config enables `clangd` and formats with `clang-format`. Homebrew LLVM must
be visible on `PATH`:

```bash
export PATH="$(brew --prefix llvm)/bin:$PATH"
```

Add that line to the shell configuration if needed.

### C# and Razor

C# uses Microsoft's `roslyn-language-server` through `roslyn.nvim`. It requires
Neovim 0.12+, the .NET 10 SDK, and the Roslyn tool:

```bash
dotnet tool install --global roslyn-language-server \
  --prerelease \
  --source https://pkgs.dev.azure.com/azure-public/vside/_packaging/vs-impl/nuget/v3/index.json
```

Make global .NET tools visible:

```bash
export PATH="$PATH:$HOME/.dotnet/tools"
```

Use `:Roslyn target` to select a solution when a repository contains multiple
targets.

### Go

Install Go, then install the official language server and import-aware
formatter:

```bash
brew install go
go install golang.org/x/tools/gopls@latest
go install golang.org/x/tools/cmd/goimports@latest
```

Make Go-installed tools visible:

```bash
export PATH="$PATH:$HOME/go/bin"
```

Telescope recognizes `go.work` and `go.mod` as project roots.

### Godot and GDScript

The `gdscript` LSP client connects to the language server built into Godot on
`127.0.0.1:6005`. Open the project in Godot while editing `.gd` files in
Neovim. The project root should contain `project.godot`.

### JavaScript and TypeScript

The config enables `ts_ls` and ESLint. Install their executables with:

```bash
npm install --global \
  typescript@6 \
  typescript-language-server \
  vscode-langservers-extracted
```

ESLint applies fix-all before saving JavaScript and TypeScript buffers. Conform
format-on-save is disabled for those filetypes to avoid competing formatters.

### Lua

Install Lua Language Server:

```bash
brew install lua-language-server
```

The config enables `lua_ls`, including support for editing this Neovim setup.

### Rust

Rust uses `rust-analyzer`; formatting falls back to the attached LSP. With
Rustup:

```bash
rustup component add rust-analyzer rustfmt clippy
```

### Swift and SwiftUI

Swift uses the `sourcekit-lsp` included with the active Xcode toolchain and the
official `swift format` command. SourceKit is restricted to Swift buffers so it
does not overlap with `clangd` for C and C++.

For an Xcode project, `xcode-build-server` can expose the selected workspace,
scheme, and compiler flags to SourceKit:

```bash
brew install xcode-build-server
xcode-build-server config -project MyApp.xcodeproj -scheme MyApp
```

Use `-workspace MyApp.xcworkspace` for a workspace. The generated
`buildServer.json` contains machine-specific paths and should normally be
ignored by Git.

## Treesitter

The configuration installs and starts parsers for:

```text
Bash, C, C++, C#, CSS, Go, Go modules, HTML, JavaScript, JSON, Lua,
Markdown, Rust, Swift, TSX, TypeScript, and YAML
```

## Formatting

Format-on-save is enabled with a one-second timeout:

| Filetype | Formatter |
| --- | --- |
| C/C++ | `clang-format` |
| Go | `goimports` |
| Swift | `swift format` |
| JavaScript/TypeScript | ESLint fix-all |
| Other LSP-backed files | LSP formatting fallback |

Manual formatting uses `<leader>cf` and prefers ESLint when its client is
attached.

## Key mappings

The leader and local leader are both `Space`.

### General

```text
Space w        save file
Space q        quit
Esc            clear search highlighting
Ctrl h/j/k/l   move between windows
Space c q      close quickfix and location lists
```

### Files and search

```text
Space e        toggle Neo-tree
Space o        focus Neo-tree
Space f f      find files from the project root
Space f g      live grep with regular expressions
Space f G      live grep with literal matching
Space f w      search for the word under the cursor
Space f p      find tracked and untracked Git files
Space f b      open buffers
Space f h      help tags
Space f r      recent files
```

Telescope shows a search-progress indicator while processing results.

### LSP and diagnostics

These mappings are buffer-local and appear after an LSP client attaches:

```text
gd             go to definition
gr             references
K              hover documentation
Space r n      rename symbol
Space c a      code action
Space d        diagnostic popup
]d / [d        next / previous diagnostic
```

`Space c f` is a global formatting mapping and applies ESLint fixes when the
ESLint client is attached.

### Git

```text
Space g b      blame current line
Space g B      toggle inline blame
]h / [h        next / previous hunk
Space g p      preview hunk
Space g d      diff current file
Space g s      stage hunk
Space g r      reset hunk
```

### Terminal

```text
Space t t      open terminal
Space t s      terminal in a horizontal split
Space t v      terminal in a vertical split
```

## Clipboard

The config uses the system clipboard:

```lua
vim.opt.clipboard = "unnamedplus"
```

- macOS uses `pbcopy` and `pbpaste`.
- Wayland systems generally require `wl-clipboard`.
- X11 systems generally require `xclip` or `xsel`.

## Troubleshooting

If an LSP is enabled but does not attach:

1. Confirm its executable is available with `command -v <executable>`.
2. Open the file inside a recognized project root such as `.git`, `Cargo.toml`,
   `go.mod`, `project.godot`, a solution, or a project file.
3. Confirm the detected filetype with `:set filetype?`.
4. Run `:checkhealth vim.lsp`. Print the log path with
   `:lua print(vim.lsp.log.get_filename())` if deeper inspection is necessary.

The Lualine statusline displays attached client names and an animated progress
indicator when a server reports background work.
