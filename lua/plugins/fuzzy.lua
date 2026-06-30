return {
  {
    'ibhagwan/fzf-lua',
    dependencies = { 'nvim-tree/nvim-web-devicons' },
    config = function()
      require('fzf-lua').setup({ 'telescope' })

      local fzf = require('fzf-lua')
      local map = vim.keymap.set
      map('n', '<leader>ff', fzf.files,       { desc = 'Find files' })
      map('n', '<leader>fg', fzf.live_grep,   { desc = 'Live grep' })
      map('n', '<leader>fb', fzf.buffers,     { desc = 'Buffers' })
      map('n', '<leader>fh', fzf.help_tags,   { desc = 'Help tags' })
      map('n', '<leader>fr', fzf.oldfiles,    { desc = 'Recent files' })
      map('n', '<leader>fd', fzf.diagnostics_workspace, { desc = 'Diagnostics' })
      map('n', '<leader>fc', fzf.commands,    { desc = 'Commands' })
    end,
  },
}
