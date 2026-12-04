local workspace = require("core.workspace.manager")

-- Workspace sessions apply only when Neovim starts with no file arguments
-- (`nvim` in a project). `nvim somefile` neither loads nor saves a session,
-- so quick edits don't overwrite the project's saved layout.

-- Auto load workspace on startup.
-- nested = true: without it, the BufRead/FileType autocmds of the restored
-- buffers don't fire, so treesitter, LSP and filetype plugins skip them.
vim.api.nvim_create_autocmd("VimEnter", {
	nested = true,
	callback = function()
		if vim.fn.argc() ~= 0 then
			return
		end
		local ws = workspace.detect_root()
		vim.g.workspace_root = ws
		workspace.register(ws)
		require("core.workspace.sessions").load(ws)
	end,
})

-- Save session on exit (only for workspace sessions, see above)
vim.api.nvim_create_autocmd("VimLeavePre", {
	callback = function()
		local ws = vim.g.workspace_root
		if ws then
			require("core.workspace.sessions").save(ws)
		end
	end,
})
