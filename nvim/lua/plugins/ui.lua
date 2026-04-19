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
          theme = "auto",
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
    dependencies = { "nvim-tree/nvim-web-devicons" },
    version = "*",
		config = function()
			require("bufferline").setup({
        options = {
          mode = "buffers",
          numbers = "none",
          diagnostics = "nvim_lsp",
          separators_style = "slant",
          show_buffer_close_icons = false,
          show_close_icon = false,
          always_show_bufferline = true,
        },
      })
		end,
	},

	{
		"folke/noice.nvim",
		dependencies = { "rcarriga/nvim-notify" },
	},
}
