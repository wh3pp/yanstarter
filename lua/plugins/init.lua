local plugins = require('yanvim.plugins')

-- For disable a group of plugins set to nil
-- plugins.editor = nil
-- plugins.ui = nil
-- plugins.ui.kanagawa = nil

-- For change some opts merge or override
local mason_opts = require('plugins.mason')
local conform_opts = require('plugins.conform')
local treesitter_opts = require('plugins.treesitter')

--- Merge
local extend = vim.tbl_deep_extend

extend('force', plugins.tools.mason_tool_installer, mason_opts)
extend('force', plugins.formatter.conform, conform_opts)
extend('force', plugins.languages.treesitter, treesitter_opts)

-- Add more plugins
plugins.custom = require('plugins.custom')
plugins.ui.kanagawa.config = function(opts)
  require('kanagawa').setup(opts)
  vim.cmd('colorscheme kanagawa')
end
return plugins
