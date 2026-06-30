return {
  {
    'williamboman/mason.nvim',
    opts = { ui = { border = 'rounded' } },
  },
  {
    'williamboman/mason-lspconfig.nvim',
    dependencies = { 'williamboman/mason.nvim', 'neovim/nvim-lspconfig' },
    config = function()
      require('mason-lspconfig').setup({
        ensure_installed = { 'lua_ls' },
        -- automatically configure any installed server
        handlers = {
          function(server)
            require('lspconfig')[server].setup({})
          end,
          -- override for lua to suppress vim global warnings
          lua_ls = function()
            require('lspconfig').lua_ls.setup({
              settings = {
                Lua = {
                  diagnostics = { globals = { 'vim' } },
                  workspace = { checkThirdParty = false },
                  telemetry = { enable = false },
                },
              },
            })
          end,
        },
      })
    end,
  },
  {
    -- LSP keymaps — Neovim 0.11 sets grn/gra/grr/gri/K by default.
    -- Add only what's missing.
    'neovim/nvim-lspconfig',
    event = { 'BufReadPre', 'BufNewFile' },
    config = function()
      vim.api.nvim_create_autocmd('LspAttach', {
        group = vim.api.nvim_create_augroup('UserLspAttach', { clear = true }),
        callback = function(ev)
          local map = function(keys, func, desc)
            vim.keymap.set('n', keys, func, { buffer = ev.buf, desc = desc })
          end
          map('gd', vim.lsp.buf.definition, 'Go to definition')
          map('<leader>ca', vim.lsp.buf.code_action, 'Code action')
          map('<leader>rn', vim.lsp.buf.rename, 'Rename')
          map('<leader>f', function() vim.lsp.buf.format({ async = true }) end, 'Format')
        end,
      })

      vim.api.nvim_create_autocmd('FileType', {
        pattern = 'qf',
        callback = function()
          local is_loclist = vim.fn.getloclist(0, { filewinid = 1 }).filewinid ~= 0
          local close_cmd = is_loclist and '<cmd>lclose<CR>' or '<cmd>cclose<CR>'
          vim.keymap.set('n', '<CR>', '<CR>' .. close_cmd, { buffer = true })
        end,
      })
    end,
  },
}
