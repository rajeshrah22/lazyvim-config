local notes_dir = vim.fn.expand('~/projects/rh-notes')
local mr_dir = vim.fn.expand('~/projects/rh-notes/MR-reviews/')

local function open(file)
  vim.cmd('edit ' .. vim.fn.fnameescape(file))
end

local function today()
  local date = os.date('%Y-%m-%d')
  local file = notes_dir .. '/' .. date .. '.md'
  if vim.fn.filereadable(file) == 0 then
    vim.fn.writefile({
      '# ' .. date, '', '',
      '# TODO', '', '',
      '# DONE TODAY',
    }, file)
  end
  open(file)
end

local function yesterday()
  local date = os.date('%Y-%m-%d', os.time() - 86400)
  open(notes_dir .. '/' .. date .. '.md')
end

local function backlog()
  open(notes_dir .. '/backlog.md')
end

local function mr_review(opts)
  local name = opts.args
  local prefix, num = name:match('^(NMT)%-(%d+)$')
  if not prefix then prefix, num = name:match('^(NMSTATE)%-(%d+)$') end
  if not prefix then prefix, num = name:match('^(NM)%-(%d+)$') end
  if not prefix then
    vim.notify('Name must match (NM|NMT|NMSTATE)-<number>', vim.log.levels.ERROR)
    return
  end
  local dir = mr_dir .. name
  if vim.fn.isdirectory(dir) == 0 then
    local link = ''
    if prefix == 'NM' then
      link = 'https://gitlab.freedesktop.org/NetworkManager/NetworkManager/-/merge_requests/' .. num
    elseif prefix == 'NMSTATE' then
      link = 'https://github.com/nmstate/nmstate/pull/' .. num
    end
    vim.fn.mkdir(dir, 'p')
    vim.fn.writefile({
      '# ' .. name,
      link,
      '',
      '# Thoughts', '', '',
    }, dir .. '/notes.md')
  end
  open(dir .. '/notes.md')
end

vim.api.nvim_create_user_command('Today',     today,     {})
vim.api.nvim_create_user_command('Yesterday', yesterday, {})
vim.api.nvim_create_user_command('Backlog',   backlog,   {})
vim.api.nvim_create_user_command('MRReview',  mr_review, { nargs = 1 })

local map = vim.keymap.set
map('n', '<leader>nt', today,     { desc = "Today's note" })
map('n', '<leader>ny', yesterday, { desc = "Yesterday's note" })
map('n', '<leader>nb', backlog,   { desc = 'Backlog' })
