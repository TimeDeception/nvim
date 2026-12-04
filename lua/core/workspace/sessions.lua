local M = {}

local session_dir = vim.fn.stdpath("data") .. "/sessions/"

-- One session file per project root: "/home/me/proj" -> "%home%me%proj.vim".
-- The name contains "%", which Ex commands expand to the current file name,
-- so every path passed to :mksession / :source goes through fnameescape().
local function session_path(path)
	local name = path:gsub("[/:]", "%%")
	return session_dir .. name .. ".vim"
end

local function ensure()
	if vim.fn.isdirectory(session_dir) == 0 then
		vim.fn.mkdir(session_dir, "p")
	end
end

function M.save(path)
	ensure()
	vim.cmd("mksession! " .. vim.fn.fnameescape(session_path(path)))
end

function M.load(path)
	local file = session_path(path)
	if vim.fn.filereadable(file) == 1 then
		vim.cmd("silent source " .. vim.fn.fnameescape(file))
		return true
	end
	return false
end

return M
