-- ----------------------------------------------------------------------------
-- Plugin Manager (lazy.nvim)
-- ----------------------------------------------------------------------------
local lazypath = vim.fn.stdpath('data') .. '/lazy/lazy.nvim'
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  vim.fn.system({
    'git',
    'clone',
    '--filter=blob:none',
    'https://github.com/folke/lazy.nvim.git',
    '--branch=stable',
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

require('lazy').setup({
  {
    'folke/flash.nvim',
    event = 'VeryLazy',
    opts = {},
    keys = {
      { 's', mode = { 'n', 'x', 'o' }, function() require('flash').jump() end, desc = 'Flash Jump' },
      { 'S', mode = { 'n', 'x', 'o' }, function() require('flash').treesitter() end, desc = 'Flash Treesitter' },
    },
  },
  {
    'echasnovski/mini.icons',
    opts = {},
    config = function(_, opts)
      local ok, icons = pcall(require, 'mini.icons')
      if ok then
        icons.setup(opts)
        icons.mock_nvim_web_devicons()
      end
    end,
  },
  {
    'echasnovski/mini.files',
    lazy = false,
    opts = {
      options = {
        use_as_default_explorer = true,
        permanent_delete = false,  -- Move deleted files to ~/.local/share/nvim/mini.files/trash
      },
    },
  },
  {
    'echasnovski/mini.diff',
    event = { 'BufReadPre', 'BufNewFile' },
    opts = {
      -- Only show signs; disable all hunk mappings
      mappings = {
        apply = '', reset = '', textobject = '',
        goto_first = '', goto_prev = '', goto_next = '', goto_last = '',
      },
    },
  },
  {
    'MeanderingProgrammer/render-markdown.nvim',
    ft = 'markdown',
    keys = {
      { '<leader>m', '<cmd>RenderMarkdown toggle<cr>', desc = 'Toggle markdown render' },
    },
    opts = {},
  },
  {
    'ellisonleao/gruvbox.nvim',
    priority = 1000,
    config = true,
    opts = {
      italic = {
        strings = false,
        emphasis = false,
        comments = false,
        operators = false,
        folds = false,
      },
    },
    init = function()
      vim.cmd.colorscheme('gruvbox')
    end,
  },
}, {
  -- lazy.nvim resets rtp; keep system treesitter parsers (markdown, etc.)
  performance = { rtp = { paths = { '/usr/lib/nvim' } } },
})
