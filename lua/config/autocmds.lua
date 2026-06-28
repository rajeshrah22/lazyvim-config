-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

return {
  {
    "BufEnter",
    {
      pattern = { "*.c", "*.h", "*.cpp", "*.hpp" },
      callback = function()
        local cwd = vim.fn.getcwd()
        if string.find(cwd, "NetworkManager") then
          vim.notify("Loading NetworkManager project config", vim.log.levels.INFO)
          vim.opt_local.tabstop = 4
          vim.opt_local.shiftwidth = 4
          vim.opt_local.expandtab = true
        end
      end,
    },
  },
}
