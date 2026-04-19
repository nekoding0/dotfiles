return {
	{ "nvim-tree/nvim-tree.lua" },
	{ "stevearc/conform.nvim" },
	{ "mfussenegger/nvim-dap" },

	-- Auto Pairs
	{
		"windwp/nvim-autopairs",
		lazy = false,
		config = function()
			local npairs = require("nvim-autopairs")
      npairs.setup({
				check_ts = true, --treesitter
			})
      
      local cmp = require("cmp")
      local cmp_autopairs = require("nvim-autopairs.completion.cmp")

      cmp.event:on(
        "confirm_done",
        cmp_autopairs.on_confirm_done()
      )
    end,
	},

	-- Surround Plugin
	{
		"kylechui/nvim-surround",
		event = "VeryLazy",
		config = function()
			require("nvim-surround").setup({})
		end,
	},

	-- Ctrl+/ untuk Comment code
	{
		"numToStr/Comment.nvim",
		config = function()
			require("Comment").setup()
		end,
	}
}
