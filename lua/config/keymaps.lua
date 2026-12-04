-- ~/.config/nvim/lua/config/keymaps.lua
-- Universal keymaps (work on both laptop and phone).
-- Plugin keymaps (Telescope, Neo-tree, LazyGit, ToggleTerm) live in their
-- lazy.nvim specs as `keys`, so the plugin loads on first use; they are not
-- repeated here, since a second mapping here would silently override them.

local map = vim.keymap.set
local opts = { noremap = true, silent = true }
local is_termux = vim.g.is_termux

-- Basic navigation (works everywhere)
map("n", "<leader>w", "<cmd>w<CR>", { desc = "Save file" })
map("n", "<leader>q", "<cmd>q<CR>", { desc = "Quit" })

-- Buffer management
map("n", "<Tab>", "<cmd>bnext<CR>", opts)
map("n", "<S-Tab>", "<cmd>bprevious<CR>", opts)
map("n", "<leader>bd", "<cmd>bdelete<CR>", { desc = "Close buffer" })

-- Window splits (always split the editor, never the file tree)
local function split_in_editor(cmd)
	return function()
		if vim.bo.filetype == "neo-tree" then
			vim.cmd("wincmd l")
		end
		vim.cmd(cmd)
	end
end

map("n", "<leader>sv", split_in_editor("vsplit"), { desc = "Vertical split" })
map("n", "<leader>sh", split_in_editor("split"), { desc = "Horizontal split" })

-- Window navigation (tree / editor / terminal)
map("n", "<C-h>", "<C-w>h", { desc = "Window left" })
map("n", "<C-j>", "<C-w>j", { desc = "Window down" })
map("n", "<C-k>", "<C-w>k", { desc = "Window up" })
map("n", "<C-l>", "<C-w>l", { desc = "Window right" })

-- Terminal mode escaping
map("t", "<C-h>", [[<C-\><C-n><C-w>h]], opts)
map("t", "<C-j>", [[<C-\><C-n><C-w>j]], opts)
map("t", "<C-k>", [[<C-\><C-n><C-w>k]], opts)
map("t", "<C-l>", [[<C-\><C-n><C-w>l]], opts)
map("t", "<Esc>", [[<C-\><C-n>]], opts)

-- LSP (these are no-ops until a server attaches)
map("n", "gd", vim.lsp.buf.definition, { desc = "Go to definition" })
map("n", "K", vim.lsp.buf.hover, { desc = "Hover documentation" })
map("n", "gi", vim.lsp.buf.implementation, { desc = "Go to implementation" })
map("n", "<leader>lr", vim.lsp.buf.rename, { desc = "Rename symbol" })
map("n", "<leader>la", vim.lsp.buf.code_action, { desc = "Code action" })
map("n", "<leader>ld", vim.diagnostic.open_float, { desc = "Show diagnostic" })
-- vim.diagnostic.goto_prev/goto_next are deprecated since 0.11
map("n", "[d", function() vim.diagnostic.jump({ count = -1, float = true }) end, { desc = "Previous diagnostic" })
map("n", "]d", function() vim.diagnostic.jump({ count = 1, float = true }) end, { desc = "Next diagnostic" })

-- Projects picker (Telescope)
map("n", "<leader>fp", function()
	require("core.workspace.telescope").pick()
end, { desc = "Projects" })

if not is_termux then
	-- Laptop-only
	map("n", "<leader>;", "<cmd>Dashboard<CR>", { desc = "Open dashboard" })
	map("n", "<leader>ut", function()
		require("config.theme").next()
	end, { desc = "Cycle colorscheme" })
else
	-- Phone-only (simpler alternatives to Telescope/Neo-tree)
	map("n", "<leader>ff", ":find ", { desc = "Find file" })
	map("n", "<leader>fg", ":vimgrep ", { desc = "Grep" })
	map("n", "<leader>e", "<cmd>Explore<CR>", { desc = "File explorer" })
	map("n", "<leader>ut", function()
		vim.cmd.colorscheme("habamax")
	end, { desc = "Reset theme" })
end

-- Terminal toggle (works everywhere) - VS Code-style panel under the editor
map("n", "<leader>tt", function()
	require("core.workspace.terminal").toggle()
end, { desc = "Toggle terminal" })
map({ "n", "t" }, "<C-\\>", function()
	require("core.workspace.terminal").toggle()
end, { desc = "Toggle terminal" })

