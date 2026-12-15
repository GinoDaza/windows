-- ----------------------------------------------------------------------------
-- Mappings & Shortcuts
-- ----------------------------------------------------------------------------
local map = vim.keymap.set

-- Press Esc to clear search highlight
map('n', '<esc>', '<cmd>nohlsearch<cr>')

-- Save file (Ctrl + S)
map({ 'n', 'i', 'v' }, '<C-s>', '<cmd>w<cr>', { desc = 'Save file' })

-- Move lines up / down (Alt + j / Alt + k)
map('n', '<A-j>', '<cmd>m .+1<cr>==', { desc = 'Move line down' })
map('n', '<A-k>', '<cmd>m .-2<cr>==', { desc = 'Move line up' })
map('v', '<A-j>', ":m '>+1<cr>gv=gv", { desc = 'Move selection down' })
map('v', '<A-k>', ":m '<-2<cr>gv=gv", { desc = 'Move selection up' })

-- Fast movement (5 lines down/up with Ctrl + j/k)
map({ 'n', 'v' }, '<C-j>', '5j', { desc = 'Move 5 lines down' })
map({ 'n', 'v' }, '<C-k>', '5k', { desc = 'Move 5 lines up' })

-- Helix-style bindings
map({ 'n', 'v', 'x' }, 'U', '<c-r>', { desc = 'Redo' })
map({ 'n', 'v', 'x' }, 'gh', '^', { desc = 'Go to start of line' })
map({ 'n', 'v', 'x' }, 'gl', '$', { desc = 'Go to end of line' })
map({ 'n', 'v', 'x' }, 'gH', 'g^', { desc = 'Go to wrapped line start' })
map({ 'n', 'v', 'x' }, 'gL', 'g$', { desc = 'Go to wrapped line end' })

-- Space e (mini.files) and Space t (floating terminal) toggle each other
local term = { buf = nil, win = nil }

local function term_is_open()
  return term.win and vim.api.nvim_win_is_valid(term.win)
end

local function close_term()
  if term_is_open() then
    vim.api.nvim_win_close(term.win, true)
  end
end

local function close_files()
  local ok, mini = pcall(require, 'mini.files')
  if ok then
    mini.close()
  end
end

map('n', '<leader>e', function()
  -- Terminal buffers have a term:// name, so use the image path instead
  local path = vim.b.image_file or vim.api.nvim_buf_get_name(0)
  if vim.bo.buftype == 'terminal' and not vim.b.image_file then
    path = nil
  end
  close_term()
  local ok, mini = pcall(require, 'mini.files')
  if ok then
    mini.open(path, true)
  end
end, { desc = 'Open Mini Files' })

-- Space e also closes mini.files from inside the explorer
vim.api.nvim_create_autocmd('User', {
  pattern = 'MiniFilesBufferCreate',
  callback = function(args)
    map('n', '<leader>e', close_files, { buffer = args.data.buf_id, desc = 'Close Mini Files' })
  end,
})
map('n', '<leader>t', function()
  if term_is_open() then
    close_term()
    return
  end
  close_files()
  local w, h = math.floor(vim.o.columns * 0.8), math.floor(vim.o.lines * 0.8)
  if not (term.buf and vim.api.nvim_buf_is_valid(term.buf)) then
    term.buf = vim.api.nvim_create_buf(false, true)
    map('n', 'q', close_term, { buffer = term.buf, desc = 'Close floating terminal' })
  end
  term.win = vim.api.nvim_open_win(term.buf, true, {
    relative = 'editor', width = w, height = h,
    col = math.floor((vim.o.columns - w) / 2),
    row = math.floor((vim.o.lines - h) / 2),
    style = 'minimal', border = 'rounded',
  })
  if vim.bo[term.buf].buftype ~= 'terminal' then
    vim.fn.termopen(vim.o.shell)
  end
  vim.cmd.startinsert()
end, { desc = 'Toggle floating terminal' })

-- Esc Esc leaves terminal mode
map('t', '<esc><esc>', [[<C-\><C-n>]], { desc = 'Exit terminal mode' })

