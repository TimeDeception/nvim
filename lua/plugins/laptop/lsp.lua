-- LSP on Neovim 0.11+: servers are configured with vim.lsp.config() and turned
-- on with vim.lsp.enable(). Keymaps are global in lua/config/keymaps.lua, so
-- there is no per-server on_attach here (it only repeated those maps).
local servers = { "lua_ls", "ts_ls", "eslint", "pyright", "ruff", "html", "cssls" }

return {
	{
		"neovim/nvim-lspconfig",
		event = { "BufReadPre", "BufNewFile" },
		dependencies = {
			"williamboman/mason.nvim",
			"williamboman/mason-lspconfig.nvim",
		},
		config = function()
			-- Mason installs the server binaries.
			require("mason").setup()
			require("mason-lspconfig").setup({
				ensure_installed = servers,
				automatic_enable = false, -- enabled explicitly below
			})

			-- lua_ls: know about Neovim's runtime, so `vim` isn't "undefined global".
			vim.lsp.config("lua_ls", {
				settings = {
					Lua = {
						runtime = { version = "LuaJIT" },
						diagnostics = { globals = { "vim" } },
						workspace = {
							checkThirdParty = false,
							library = { vim.env.VIMRUNTIME },
						},
					},
				},
			})

			-- ruff organizes imports (via conform), so pyright doesn't also offer it.
			vim.lsp.config("pyright", {
				settings = {
					pyright = { disableOrganizeImports = true },
				},
			})

			vim.lsp.enable(servers)
		end,
	},
}
