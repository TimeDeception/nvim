-- Only the editor background is transparent (so the WezTerm blur/wallpaper
-- shows through behind code). transparent.nvim's default list also cleared
-- CursorLine, StatusLine and syntax groups, which flattened lualine (its
-- "auto" theme reads StatusLine) and hid the cursorline. Statusline, tabline,
-- floats, popups and Neo-tree keep solid backgrounds.
-- :TransparentToggle switches it off/on for the session.
return {
	"xiyaowong/transparent.nvim",
	lazy = false,
	priority = 1000,
	config = function()
		require("transparent").setup({
			groups = {
				"Normal",
				"NormalNC",
				"EndOfBuffer",
				"SignColumn",
				"LineNr",
				"FoldColumn",
			},
			extra_groups = {},
			exclude_groups = {},
		})
		vim.cmd("TransparentEnable")
	end,
}
