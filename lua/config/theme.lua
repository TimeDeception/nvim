-- ~/.config/nvim/lua/config/theme.lua
-- Colorscheme selection, persistence and desktop-theme sync.
--
--  • Default on the laptop is "esoteric" (colors/esoteric.lua), which is built
--    from the active desktop theme (~/.config/themes/current, via palette.lua).
--  • :SetColorscheme <name> and <leader>ut remember a manual pick in
--    stdpath("state"), not in this repo, so picking a theme doesn't dirty git.
--  • When the desktop theme or wallpaper changes, open Neovims re-apply
--    "esoteric" automatically (only if it's the active scheme).

local M = {}

local uv = vim.uv or vim.loop
local state_dir = vim.fn.stdpath("state")
local state_file = state_dir .. "/colorscheme"
local palette_path = vim.fn.expand("~/.config/themes/palette.lua")
local current_dir = vim.fn.expand("~/.config/themes/current")
local has_desktop_theme = not vim.g.is_termux and vim.fn.filereadable(palette_path) == 1

M.cycle = { "esoteric", "catppuccin", "tokyonight", "gruvbox", "rose-pine", "nightfox" }

local function read_saved()
	local f = io.open(state_file, "r")
	if not f then
		return nil
	end
	local name = f:read("*l")
	f:close()
	if name and name ~= "" then
		return name
	end
end

local function save(name)
	vim.fn.mkdir(state_dir, "p")
	local f = io.open(state_file, "w")
	if f then
		f:write(name)
		f:close()
	end
end

--- Apply a colorscheme, falling back to habamax if it fails.
function M.apply(name)
	local ok, err = pcall(vim.cmd.colorscheme, name)
	if not ok then
		vim.notify("colorscheme " .. name .. " failed: " .. tostring(err), vim.log.levels.WARN)
		pcall(vim.cmd.colorscheme, "habamax")
	end
	return ok
end

--- Apply and remember.
function M.set(name)
	if M.apply(name) then
		save(name)
	end
end

--- Next scheme in M.cycle, starting from the one that's active now.
function M.next()
	local current = vim.g.colors_name or ""
	local index = 0
	for i, name in ipairs(M.cycle) do
		if current:sub(1, #name) == name then
			index = i
		end
	end
	local name = M.cycle[index % #M.cycle + 1]
	M.set(name)
	vim.notify("Theme: " .. name, vim.log.levels.INFO)
end

------------------------------------------------------------
-- Startup
------------------------------------------------------------
local default
if vim.g.is_termux then
	default = "habamax"
elseif has_desktop_theme then
	default = "esoteric"
else
	default = "tokyonight-moon"
end
M.apply(read_saved() or default)

vim.api.nvim_create_user_command("SetColorscheme", function(opts)
	M.set(opts.args)
end, { nargs = 1, complete = "color", desc = "Set and remember a colorscheme" })

------------------------------------------------------------
-- Follow desktop theme changes (apply-theme.sh rewrites colors.lua)
------------------------------------------------------------
if has_desktop_theme and vim.fn.isdirectory(current_dir) == 1 then
	local watcher = uv.new_fs_event()
	local debounce = uv.new_timer()
	if watcher and debounce then
		watcher:start(current_dir, {}, function(err, fname)
			if err or fname ~= "colors.lua" then
				return
			end
			debounce:stop()
			debounce:start(150, 0, vim.schedule_wrap(function()
				if vim.g.colors_name == "esoteric" then
					M.apply("esoteric")
				end
			end))
		end)
		vim.api.nvim_create_autocmd("VimLeavePre", {
			callback = function()
				watcher:stop()
				debounce:stop()
			end,
		})
	end
end

return M
