local M = {}

-- Switch to a project: make it the working directory, remember it as the
-- workspace (so its session saves on exit), then pick a file in it.
-- Used by the Telescope projects picker and the dashboard.
function M.open_project(path)
	local expanded = vim.fn.expand(path)
	if vim.fn.isdirectory(expanded) == 0 then
		vim.notify("Not a directory: " .. expanded, vim.log.levels.WARN)
		return
	end

	-- :cd sets the global directory; a separate :lcd isn't needed.
	vim.cmd.cd(vim.fn.fnameescape(expanded))
	vim.g.workspace_root = expanded
	require("core.workspace.manager").register(expanded)

	vim.notify("Switched to project: " .. vim.fn.fnamemodify(expanded, ":t"))

	require("telescope.builtin").find_files({ cwd = expanded })
end

return M
