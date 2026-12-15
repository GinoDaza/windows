-- ============================================================================
-- Minimal Neovim Configuration
-- Location: ~/.config/nvim/init.lua
-- Works standalone in WSL & Linux
-- ============================================================================

if vim.loader then
  vim.loader.enable()
end

-- Silence missing treesitter parser errors gracefully
local ts_start = vim.treesitter.start
vim.treesitter.start = function(buf, lang)
  pcall(ts_start, buf, lang)
end

-- ----------------------------------------------------------------------------
-- Essential Options
-- ----------------------------------------------------------------------------
vim.g.mapleader = ' '         -- Space as Leader key

-- Disable netrw (replaced by mini.files for directories)
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

vim.opt.number = true         -- Show line numbers
vim.opt.cursorline = true     -- Highlight current line
vim.opt.wrap = false          -- Don't wrap long lines by default
vim.opt.scrolloff = 4         -- Keep 4 lines visible above/below cursor

-- Indentation (4 spaces)
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.smartindent = true

-- Search settings
vim.opt.ignorecase = true     -- Case-insensitive search...
vim.opt.smartcase = true      -- ...unless capital letters are used
vim.opt.hlsearch = true       -- Highlight search matches

-- Undo & Performance
vim.opt.undofile = true       -- Save undo history to file
vim.opt.swapfile = false      -- Disable swap files

-- Whitespace display
vim.opt.list = true
vim.opt.listchars = { tab = '» ', trail = '·', nbsp = '␣' }

require('config.plugins')
require('config.keymaps')
require('config.minifiles_git')
require('config.autocmds')
