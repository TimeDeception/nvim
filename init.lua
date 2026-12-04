------------------------------------------------------------
-- Leader keys (MUST be first, before any plugin or mapping)
------------------------------------------------------------
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

------------------------------------------------------------
-- Environment detection
------------------------------------------------------------
vim.g.is_termux = vim.fn.isdirectory("/data/data/com.termux") == 1
vim.g.is_ssh = os.getenv("SSH_CONNECTION") ~= nil

------------------------------------------------------------
-- Options before plugins, so plugins see the final values.
-- All options live in lua/config/options.lua.
------------------------------------------------------------
require("config.options")

------------------------------------------------------------
-- Session + workspace autocmds
------------------------------------------------------------
require("core.startup").setup()

require("core.bootstrap")

------------------------------------------------------------
-- Plugin system (lazy.nvim)
------------------------------------------------------------
require("config.lazy")

------------------------------------------------------------
-- Colorscheme: follows the desktop theme ("esoteric") on the
-- laptop, remembers manual picks, reloads on theme changes.
------------------------------------------------------------
require("config.theme")

------------------------------------------------------------
-- Keymaps
------------------------------------------------------------
require("config.keymaps")
