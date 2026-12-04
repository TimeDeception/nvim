return {
	"folke/which-key.nvim",
	event = "VeryLazy",
	config = function()
		local wk = require("which-key")
		wk.setup({
			-- which-key v3 renamed `window` to `win` (`window` is ignored with a warning)
			win = {
				border = "single",
			},
		})

		wk.add({
			{ "<leader>f", group = "file/find" },
			{ "<leader>e", desc = "File explorer" },
			{ "<leader>g", group = "git" },
			{ "<leader>l", group = "lsp" },
			{ "<leader>b", group = "buffer" },
			{ "<leader>s", group = "split" },
			{ "<leader>t", group = "terminal" },
			{ "<leader>u", group = "ui" },
		})
	end,
}
