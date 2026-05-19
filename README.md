# nvim config

Personal Neovim configuration built on Neovim 0.12+.

## Plugins

| Plugin | Purpose |
|---|---|
| [lazy.nvim](https://github.com/folke/lazy.nvim) | Plugin manager |
| [tokyonight.nvim](https://github.com/folke/tokyonight.nvim) | Colorscheme |
| [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig) | LSP client config |
| [mason.nvim](https://github.com/mason-org/mason.nvim) | LSP/tool installer |
| [mason-lspconfig](https://github.com/mason-org/mason-lspconfig.nvim) | Mason + lspconfig bridge |
| [none-ls.nvim](https://github.com/nvimtools/none-ls.nvim) | Formatters & linters |
| [mason-null-ls](https://github.com/jay-babu/mason-null-ls.nvim) | Mason + none-ls bridge |
| [nvim-cmp](https://github.com/hrsh7th/nvim-cmp) | Autocompletion |
| [LuaSnip](https://github.com/L3MON4D3/LuaSnip) | Snippets |
| [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter) | Syntax highlighting |
| [telescope.nvim](https://github.com/nvim-telescope/telescope.nvim) | Fuzzy finder |
| [neo-tree.nvim](https://github.com/nvim-neo-tree/neo-tree.nvim) | File explorer |
| [bufferline.nvim](https://github.com/akinsho/bufferline.nvim) | Buffer tabs |
| [lualine.nvim](https://github.com/nvim-lualine/lualine.nvim) | Status line |

## LSP servers

- `lua_ls` — Lua
- `ruby_lsp` — Ruby

## Formatters & linters (via none-ls)

- `stylua` — Lua formatter
- `rubocop` — Ruby formatter + linter
- `prettier` — JS/HTML/CSS formatter

## Setup

**Requirements:** Neovim 0.12+, `git`, `make`, `node`, `ruby`

```bash
git clone https://github.com/anwar7akim/nvim-config.git ~/.config/nvim
nvim
```

Lazy.nvim will bootstrap itself and install all plugins on first launch. Mason will then auto-install all LSP servers and formatters.

## Keybindings

### Navigation
| Key | Action |
|---|---|
| `<C-n>` | Toggle/focus file explorer |
| `<C-p>` | Find files |
| `<leader>fg` | Live grep |
| `<S-l>` | Next tab |
| `<S-h>` | Previous tab |
| `<leader>x` | Close tab |

### LSP
| Key | Action |
|---|---|
| `K` | Hover docs |
| `gd` | Go to definition |
| `gr` | Find references |
| `<leader>rn` | Rename symbol |
| `<leader>ca` | Code actions |
| `<leader>f` | Format file |
