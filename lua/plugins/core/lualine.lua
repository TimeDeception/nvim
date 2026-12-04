-- Statusline. With the "esoteric" colorscheme the theme is built from the
-- desktop palette: each mode gets its own colour (normal = the theme's accent,
-- insert = green, visual = magenta, replace = red, command = yellow) on solid
-- section backgrounds. Other colorschemes use lualine's "auto" theme.
-- Rebuilt on every :colorscheme, so desktop theme changes recolour it live.

local function esoteric_theme()
	local ok, palette = pcall(dofile, vim.fn.expand("~/.config/themes/palette.lua"))
	local p = ok and type(palette) == "table" and palette.get() or nil
	if not p then
		return "auto"
	end
	local a = p.ansi
	local function mode(color)
		return {
			a = { fg = p.bg, bg = color, gui = "bold" },
			b = { fg = color, bg = p.bghover },
			c = { fg = p.fg, bg = p.bgalt },
		}
	end
	return {
		normal = mode(p.accent),
		insert = mode(a[3]),
		visual = mode(a[6]),
		replace = mode(a[2]),
		command = mode(a[4]),
		terminal = mode(a[7]),
		inactive = {
			a = { fg = p.fgdim, bg = p.bgalt },
			b = { fg = p.fgdim, bg = p.bgalt },
			c = { fg = p.fgdim, bg = p.bgalt },
		},
	}
end

local function opts()
	return {
		options = {
			theme = vim.g.colors_name == "esoteric" and esoteric_theme() or "auto",
			globalstatus = true,
			section_separators = { left = "", right = "" },
			component_separators = { left = "", right = "" },
		},
		sections = {
			lualine_a = { { "mode", separator = { left = "" }, right_padding = 2 } },
			lualine_b = { "branch", "diff", "diagnostics" },
			lualine_c = { { "filename", path = 1 } },
			lualine_x = { "filetype" },
			lualine_y = { "progress" },
			lualine_z = { { "location", separator = { right = "" }, left_padding = 2 } },
		},
	}
end

return {
	"nvim-lualine/lualine.nvim",
	dependencies = { "nvim-tree/nvim-web-devicons" },
	event = "VeryLazy",
	config = function()
		require("lualine").setup(opts())
		vim.api.nvim_create_autocmd("ColorScheme", {
			group = vim.api.nvim_create_augroup("lualine_theme", { clear = true }),
			callback = function()
				require("lualine").setup(opts())
			end,
		})
	end,
}
