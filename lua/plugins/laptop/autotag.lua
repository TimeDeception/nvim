-- Needs treesitter parsers, so it's laptop-only (the phone has no treesitter).
return {
	"windwp/nvim-ts-autotag",
	ft = { "html", "javascript", "typescript", "javascriptreact", "typescriptreact" },
	dependencies = { "nvim-treesitter/nvim-treesitter" },
	opts = {},
}
