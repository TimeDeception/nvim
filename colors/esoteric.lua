-- ~/.config/nvim/colors/esoteric.lua
-- A colorscheme generated from the active desktop theme (Esoteric-Dev):
-- ~/.config/themes/palette.lua reads ~/.config/themes/current/ and returns the
-- nine theme colours plus 16 ANSI colours, which map onto base16 here and are
-- rendered by mini.base16. lua/config/theme.lua re-runs this on theme changes.

local function fallback(reason)
	vim.notify("esoteric: " .. reason .. "; using habamax", vim.log.levels.WARN)
	vim.cmd.colorscheme("habamax")
end

local ok, palette = pcall(dofile, vim.fn.expand("~/.config/themes/palette.lua"))
if not ok or type(palette) ~= "table" then
	return fallback("no ~/.config/themes/palette.lua")
end

local p = palette.get()
if not p then
	return fallback("no desktop theme is active")
end

local has_mini, base16 = pcall(require, "mini.base16")
if not has_mini then
	return fallback("mini.base16 is not installed")
end

local ansi, brights = p.ansi, p.brights
vim.o.background = palette.is_light(p.bg) and "light" or "dark"

base16.setup({
	palette = {
		base00 = p.bg, -- background
		base01 = p.bgalt, -- statusline, cursorline, floats
		base02 = p.bghover, -- selection
		base03 = p.fgdim, -- comments, line numbers
		base04 = palette.mix(p.fgdim, p.fg, 0.5), -- dark foreground
		base05 = p.fg, -- default foreground
		base06 = p.fg,
		base07 = brights[8],
		base08 = ansi[2], -- variables, tags (red)
		base09 = palette.mix(ansi[2], ansi[4], 0.5), -- numbers, constants (orange)
		base0A = ansi[4], -- types, search (yellow)
		base0B = ansi[3], -- strings (green)
		base0C = ansi[7], -- escapes, regex (cyan)
		base0D = p.accent, -- functions: the theme's accent
		base0E = ansi[6], -- keywords (magenta)
		base0F = p.urgent, -- deprecated, embedded
	},
	use_cterm = true,
})

-- Theme accents on a few UI groups mini.base16 leaves neutral.
local hl = vim.api.nvim_set_hl
hl(0, "CursorLineNr", { fg = p.accent, bold = true })
hl(0, "FloatBorder", { fg = p.accent, bg = p.bgalt })
hl(0, "WinSeparator", { fg = p.border })
hl(0, "Visual", { bg = p.selection_bg })

vim.g.colors_name = "esoteric"
