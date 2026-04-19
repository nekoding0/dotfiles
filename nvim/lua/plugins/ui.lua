return {
-- color scheme 
  {
    "catppuccin/nvim",
    name = "catppuccin",
    lazy = false,
    priority = 1000,
    config = function ()
      require("catppuccin").setup({
        flavour = "mocha",
        transparent_background = false,
        integrations = {
          cmp = true,
          gitsigns = true,
          nvimtree = true,
          treesitter = true,
          mason = true,
        },
      })

      vim.cmd.colorscheme("catppuccin")
    end,
  },
-- lualine
	{
		"nvim-lualine/lualine.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },

		config = function()
      local lualine = require("lualine")

      lualine.setup({
        options = {
          theme = "catppuccin",
          section_separators = { left = "", right = "" },
          component_separators = { left = "│", right = "│" },
          globalstatus = true,
        },

        sections = {
          lualine_a = {
            {
              "mode",
              icon = ""
            },
          },
          lualine_b = {
            {
              "branch",
              icon = "",
            },
            "diff",
          },
        lualine_c = {
          {
          "filename",
          path = 1,
          },
        },
        lualine_x = {
          {
            "diagnostics",
            source = { "nvim_lsp" },
            symbol = {
              error = " ",
              warn = " ",
              info = " ",
              hint = ""
            },
          },
          "encoding",
          "filetype",
        },
        lualine_y = {
          "progress",
        },
        lualine_z = {
          {
            "location",
          },
        },
      },
    })
		end,
	},

	{
		"akinsho/bufferline.nvim",
		config = function()
			require("bufferline").setup()
		end,
	},

	{
		"folke/noice.nvim",
		dependencies = { "rcarriga/nvim-notify" },
	},
}
