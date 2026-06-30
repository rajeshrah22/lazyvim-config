-- leader must be set before lazy loads any plugin
vim.g.mapleader = ' '
vim.g.maplocalleader = '\\'

require('config.options')
require('config.keymaps')
require('config.notes')
require('config.lazy')
