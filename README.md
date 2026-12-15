# nvim-config

My personal Neovim configuration, based on [LazyVim](https://github.com/LazyVim/LazyVim).

## Environment

- Neovim 0.12+ on WSL2 (Ubuntu)
- [Neovide](https://neovide.dev/) as the GUI (`neovide --wsl`)
- JetBrainsMono Nerd Font + Yu Gothic UI (Japanese fallback)

## Features

- Colorscheme: catppuccin-macchiato
- GDScript support: Treesitter highlighting, Godot LSP, tab indentation
- C support: clangd (via LazyVim extra)
- Clipboard paste with Ctrl+V in insert / command-line / terminal mode

## Installation

    git clone https://github.com/Yousay-mikansei/nvim-config ~/.config/nvim
    nvim

Plugins are installed automatically on first launch.

## License

Apache-2.0
