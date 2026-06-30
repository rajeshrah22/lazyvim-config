return {
  {
    'nvim-treesitter/nvim-treesitter',
    build = ':TSUpdate',
    config = function()
      require('nvim-treesitter').setup({
        ensure_installed = { 'lua', 'vim', 'vimdoc', 'bash', 'json', 'yaml', 'markdown', 'markdown_inline' },
        auto_install = true,
      })
    end,
  },
}
