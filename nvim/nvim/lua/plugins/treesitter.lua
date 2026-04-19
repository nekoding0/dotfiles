return {
	{
	"nvim-treesitter/nvim-treesitter",
	build = ":TSUpdate",
	lazy = false,
	opts = {
		ensure_installed = {"lua", "javascript", "typescript", "html", "css" },
		highlight = { enable = true }
	},
},
}
