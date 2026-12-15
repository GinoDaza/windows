-- Git status in mini.files. Never blocks opening: `git status` runs async,
-- cached results are drawn immediately and redrawn when git finishes.
local git_ns = vim.api.nvim_create_namespace('minifiles_git')
local git = { cache = {}, running = {}, pending = {} } -- keyed by repo root

-- Porcelain XY code -> symbol + highlight (worktree state wins over index)
local function git_style(xy)
  local x, y = xy:sub(1, 1), xy:sub(2, 2)
  if xy == '??' then return 'U', 'MiniDiffSignAdd' end
  if x == 'U' or y == 'U' or xy == 'AA' or xy == 'DD' then return '!', 'DiagnosticError' end
  if y == 'M' or y == 'T' then return 'M', 'MiniDiffSignChange' end
  if y == 'D' or x == 'D' then return 'D', 'MiniDiffSignDelete' end
  if x == 'A' then return 'A', 'MiniDiffSignAdd' end
  if x == 'R' or x == 'C' then return 'R', 'MiniDiffSignChange' end
  return 'M', 'MiniDiffSignChange' -- staged modification
end

local function git_draw(buf)
  if not vim.api.nvim_buf_is_valid(buf) then return end
  vim.api.nvim_buf_clear_namespace(buf, git_ns, 0, -1)
  local ok_mf, mf = pcall(require, 'mini.files')
  if not ok_mf then return end
  for i, line in ipairs(vim.api.nvim_buf_get_lines(buf, 0, -1, false)) do
    local ok, entry = pcall(mf.get_fs_entry, buf, i)
    if ok and entry then
      local root = vim.fs.root(entry.path, '.git')
      local st = root and git.cache[root] and git.cache[root][entry.path]
      if st then
        local sym, hl = st.sym, st.hl
        if entry.fs_type == 'directory' then sym = '•' end
        local name_col = line:match('^/%d+/.-/()')
        if name_col then
          pcall(vim.api.nvim_buf_set_extmark, buf, git_ns, i - 1, name_col - 1,
            { end_row = i, end_col = 0, hl_group = hl, priority = 150 })
        end
        pcall(vim.api.nvim_buf_set_extmark, buf, git_ns, i - 1, 0,
          { virt_text = { { sym, hl } }, virt_text_pos = 'right_align', priority = 150 })
      end
    end
  end
end

local function git_redraw_all()
  for _, buf in ipairs(vim.api.nvim_list_bufs()) do
    if vim.bo[buf].filetype == 'minifiles' then git_draw(buf) end
  end
end

local function git_refresh(root)
  if git.running[root] then git.pending[root] = true; return end
  git.running[root] = true
  vim.system(
    { 'git', '--no-optional-locks', 'status', '--porcelain=v1', '-z', '--untracked-files=normal' },
    { cwd = root, text = true },
    vim.schedule_wrap(function(res)
      git.running[root] = nil
      if res.code == 0 then
        local map_ = {}
        local items = vim.split(res.stdout or '', '\0', { plain = true })
        local i = 1
        while i <= #items do
          local item = items[i]
          if #item > 3 then
            local xy, rel = item:sub(1, 2), item:sub(4):gsub('/$', '')
            if xy:find('[RC]') then i = i + 1 end -- skip rename/copy source path
            if xy ~= '!!' then
              local sym, hl = git_style(xy)
              local path = root .. '/' .. rel
              map_[path] = { sym = sym, hl = hl }
              -- Propagate to parent directories (first status found wins)
              local dir = vim.fs.dirname(path)
              while #dir > #root and not map_[dir] do
                map_[dir] = { sym = sym, hl = hl }
                dir = vim.fs.dirname(dir)
              end
            end
          end
          i = i + 1
        end
        git.cache[root] = map_
        git_redraw_all()
      end
      if git.pending[root] then git.pending[root] = nil; git_refresh(root) end
    end)
  )
end

local function git_refresh_open_roots()
  local seen = {}
  for _, buf in ipairs(vim.api.nvim_list_bufs()) do
    if vim.bo[buf].filetype == 'minifiles' then
      local ok, entry = pcall(require('mini.files').get_fs_entry, buf, 1)
      local root = ok and entry and vim.fs.root(entry.path, '.git')
      if root and not seen[root] then seen[root] = true; git_refresh(root) end
    end
  end
end

vim.api.nvim_create_autocmd('User', {
  pattern = 'MiniFilesBufferUpdate',
  callback = function(args)
    local buf = args.data.buf_id
    git_draw(buf) -- cached state, instant
    local ok, entry = pcall(require('mini.files').get_fs_entry, buf, 1)
    local root = ok and entry and vim.fs.root(entry.path, '.git')
    if root and not git.cache[root] then git_refresh(root) end -- first visit to a repo
  end,
})

-- Fresh status on every open and after file actions (create/rename/delete...)
vim.api.nvim_create_autocmd('User', {
  pattern = { 'MiniFilesExplorerOpen', 'MiniFilesAction*' },
  callback = function() vim.schedule(git_refresh_open_roots) end,
})
