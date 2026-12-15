-- ----------------------------------------------------------------------------
-- Useful Autocommands (Built-in)
-- ----------------------------------------------------------------------------

-- Briefly highlight text when copying (yank)
vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Highlight yanked text',
  callback = function()
    vim.hl.on_yank({ timeout = 250 })
  end,
})

-- Wrap long lines only for prose (markdown / text); code stays unwrapped
vim.api.nvim_create_autocmd('FileType', {
  desc = 'Soft-wrap prose files',
  pattern = { 'markdown', 'text' },
  callback = function()
    vim.opt_local.wrap = true
    vim.opt_local.linebreak = true    -- break at word boundaries
    vim.opt_local.breakindent = true  -- keep indentation on wrapped lines
    vim.opt_local.list = false        -- no trailing-space dots in prose
  end,
})

-- render-markdown.nvim needs the treesitter highlighter active to align tables
vim.api.nvim_create_autocmd('FileType', {
  desc = 'Start treesitter for markdown',
  pattern = 'markdown',
  callback = function(ev)
    pcall(vim.treesitter.start, ev.buf, 'markdown')
    -- fixed sign column so the plugin's table width calculation matches the real text area
    vim.opt_local.signcolumn = 'yes'
  end,
})

-- Remove trailing whitespaces on save
vim.api.nvim_create_autocmd('BufWritePre', {
  pattern = '*',
  command = [[:%s/\s\+$//e]],
})

-- Show images small in a terminal buffer using chafa
vim.api.nvim_create_autocmd('BufReadCmd', {
  desc = 'Preview images with chafa',
  pattern = { '*.png', '*.jpg', '*.jpeg', '*.gif', '*.webp', '*.bmp' },
  callback = function(ev)
    local file = vim.fn.fnamemodify(ev.file, ':p')
    vim.wo.number = false
    vim.wo.relativenumber = false
    vim.wo.signcolumn = 'no'
    vim.wo.cursorline = false
    local w, h = vim.api.nvim_win_get_width(0), vim.api.nvim_win_get_height(0)
    vim.b.image_file = file
    vim.api.nvim_create_autocmd('TermClose', {
      buffer = ev.buf,
      once = true,
      callback = function()
        -- Remove the "[Process exited 0]" line
        vim.defer_fn(function()
          if not vim.api.nvim_buf_is_valid(ev.buf) then
            return
          end
          local lines = vim.api.nvim_buf_get_lines(ev.buf, 0, -1, false)
          for i = #lines, 1, -1 do
            if lines[i]:match('^%[Process exited %d+%]$') then
              vim.bo[ev.buf].modifiable = true
              vim.api.nvim_buf_set_lines(ev.buf, i - 1, i, false, {})
              vim.bo[ev.buf].modifiable = false
              break
            end
          end
        end, 50)
      end,
    })
    vim.fn.termopen({
      'chafa',
      '--view-size=' .. w .. 'x' .. h,
      '--size=' .. math.floor(w * 0.75) .. 'x' .. math.floor(h * 0.75),
      '--work=5',
      '--scale=1.0',
      '--align=mid,mid',
      file,
    })
  end,
})
