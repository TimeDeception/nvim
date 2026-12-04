-- conform.nvim: format on save. Before, it loaded on BufWritePre but had no
-- format_on_save, so it never ran. Formatters come from PATH (stylua and
-- prettier via home-manager in Esoteric-Dev; ruff via Mason). Missing ones
-- fall back to the attached LSP's formatter.
return {
	{
		"stevearc/conform.nvim",
		event = { "BufWritePre" },
		cmd = { "ConformInfo" },
		keys = {
			{
				"<leader>lf",
				function()
					require("conform").format({ async = true, lsp_format = "fallback" })
				end,
				desc = "Format buffer",
			},
		},
		opts = {
			formatters_by_ft = {
				lua = { "stylua" },
				python = { "ruff_organize_imports", "ruff_format" },
				javascript = { "prettier" },
				typescript = { "prettier" },
				javascriptreact = { "prettier" },
				typescriptreact = { "prettier" },
				html = { "prettier" },
				css = { "prettier" },
				json = { "prettier" },
				yaml = { "prettier" },
				markdown = { "prettier" },
			},
			format_on_save = function()
				-- :let g:disable_autoformat = 1 to turn it off for a session
				if vim.g.disable_autoformat then
					return nil
				end
				return { timeout_ms = 1000, lsp_format = "fallback" }
			end,
		},
	},
}
