-- nvim-treesitter is on its `main` branch (see lazy-lock.json). That branch
-- dropped the old `require("nvim-treesitter.configs").setup{ ensure_installed,
-- highlight, indent }` API, so those options did nothing. On `main`:
--   • parsers are installed with require("nvim-treesitter").install{...}
--     (needs the `tree-sitter` CLI and a C compiler on PATH);
--   • highlighting is started per buffer with vim.treesitter.start();
--   • indent is opt-in through 'indentexpr'.
-- The plugin does not support lazy-loading.

local parsers = {
	"html", "css", "javascript", "typescript", "tsx",
	"lua", "bash", "python", "json", "yaml", "toml",
	"markdown", "markdown_inline", "vim", "vimdoc", "query",
}

return {
	{
		"nvim-treesitter/nvim-treesitter",
		branch = "main",
		lazy = false,
		build = ":TSUpdate",
		config = function()
			local ts = require("nvim-treesitter")

			if vim.fn.executable("tree-sitter") == 1 and vim.fn.executable("cc") == 1 then
				ts.install(parsers) -- no-op for parsers already installed
			else
				vim.schedule(function()
					vim.notify(
						"nvim-treesitter: install the `tree-sitter` CLI and a C compiler to build parsers",
						vim.log.levels.WARN
					)
				end)
			end

			vim.api.nvim_create_autocmd("FileType", {
				group = vim.api.nvim_create_augroup("treesitter_start", { clear = true }),
				callback = function(args)
					-- Fails quietly when there's no parser for this filetype.
					if pcall(vim.treesitter.start, args.buf) then
						vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
					end
				end,
			})
		end,
	},
}
