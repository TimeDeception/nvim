-- ~/.config/nvim/lua/config/options.lua
-- Every option, in one place (laptop + phone). Loaded from init.lua before
-- plugins. Neovim is always UTF-8 internally, so 'encoding' and
-- scriptencoding aren't set.

local is_termux = vim.g.is_termux

------------------------------------------------------------
-- Shared base options
------------------------------------------------------------
vim.opt.expandtab = true
vim.opt.tabstop = 2
vim.opt.softtabstop = 2
vim.opt.shiftwidth = 2
vim.opt.autoindent = true
vim.opt.smartindent = true

vim.opt.number = true
vim.opt.cursorline = true
vim.opt.signcolumn = "yes" -- gitsigns/diagnostics don't shift the text
vim.opt.title = true

vim.opt.hlsearch = true
vim.opt.ignorecase = true
vim.opt.smartcase = true

vim.opt.wildmode = { "longest", "list" }
-- Over SSH there is no local clipboard: copy through the terminal (OSC 52).
if vim.env.SSH_TTY then
	vim.g.clipboard = "osc52"
end
vim.opt.clipboard = "unnamedplus"
vim.opt.fileencoding = "utf-8"
vim.opt.undofile = true

vim.opt.updatetime = is_termux and 2000 or 1000

------------------------------------------------------------
-- Environment-specific options
------------------------------------------------------------
if is_termux then
	--------------------------------------------------------
	-- PHONE (Termux)
	--------------------------------------------------------

	vim.opt.termguicolors = false
	vim.opt.lazyredraw = true

	vim.opt.showtabline = 0
	vim.opt.cmdheight = 1

	vim.opt.swapfile = false
	vim.opt.backup = false
	vim.opt.writebackup = false

	vim.opt.synmaxcol = 200
	vim.opt.history = 100

	vim.opt.grepprg = "grep -n $* /dev/null"

	vim.g.loaded_node_provider = 0
	vim.g.loaded_perl_provider = 0
	vim.g.loaded_ruby_provider = 0

	vim.diagnostic.config({
		virtual_text = false,
		signs = true,
		underline = true,
		update_in_insert = false,
	})

	vim.api.nvim_echo({
		{ "📱 Phone mode active - lightweight config loaded", "Title" },
	}, false, {})
else
	--------------------------------------------------------
	-- LAPTOP
	--------------------------------------------------------

	vim.opt.equalalways = false
	vim.opt.splitright = true
	vim.opt.splitbelow = true
	vim.opt.termguicolors = true
	vim.opt.showtabline = 2

	-- 'grepprg' is a single command, not a shell fallback chain.
	vim.opt.grepprg = "rg --vimgrep --smart-case"
	vim.opt.grepformat = "%f:%l:%c:%m"

	vim.diagnostic.config({
		virtual_text = true,
		signs = true,
		underline = true,
		update_in_insert = false,
	})
end
