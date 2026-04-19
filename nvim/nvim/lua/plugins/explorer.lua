return {
  {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "MunifTanjim/nui.nvim",
      "nvim-tree/nvim-web-devicons",
    },
    config = function ()
      require("neo-tree").setup({
        close_if_last_window = true,
        popup_border_style = "rounded",

        filesystem = {
          filtered_items = {
          hide_dotfiles = false,
        },
        },
        window = {
          width = 30,
        },
      })

      -- Konfigurasi Indentasi
      default_component_configs = {
        indent = {
          indent_size = 2,
          padding = 1,
        },
        icon = {
          folder_closed = "",
          folder_open = ""
        },
      }
      window = {
        mapping = {
          ["l"] = "open",
          ["h"] = "close_node",
          ["<CR>"] = "open",
          ["v"] = "open_vsplit",
          ["s"] = "open_split",
          ["q"] = "close_window",
        },
      }
    end,
  },
}
