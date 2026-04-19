return {
  {
    "hrsh7th/nvim-cmp",
    event = "InsertEnter",
    dependencies = {
      "hrsh7th/cmp-nvim-lsp",
      "hrsh7th/cmp-buffer",
      "hrsh7th/cmp-path",
      "saadparwaiz1/cmp_luasnip",
      "L3MON4D3/LuaSnip",
      "rafamadriz/friendly-snippets",
      "onsails/lspkind.nvim",

    },
    config = function()
      local cmp = require("cmp")
      local luasnip = require("luasnip")
      local lspkind = require("lspkind")

      vim.api.nvim_set_hl(0, "CmpSel", {
        bg = "#3b4261",
        fg = "NONE",
        bold = true,
      })

      vim.api.nvim_set_hl(0, "CmpPmenu", {
        bg = "#1e222a"
      })

      vim.api.nvim_set_hl(0, "CmpItemKindCodeium", {
        fg = "#A3BE8C",
        bold = true,
      })

      cmp.setup({
        snippet = {
          expand = function(args)
            luasnip.lsp_expand(args.body)
          end,
        },

        window = {
          completion = {
            border = "rounded",
            winhighlight = "Normal:CmpPmenu,CursorLine:CmpSel,Search:None",
            completeopt = "menu,menuone,noinsert",
          },
          documentation = {
            border = "rounded",
          },
        },

        mapping = cmp.mapping.preset.insert({
          ["<C-Space>"] = cmp.mapping.complete(),
          ["<C-e>"] = cmp.mapping.abort(),
          ["<CR>"] = cmp.mapping.confirm({ select = true }),
          ["<Tab>"] = cmp.mapping(function(fallback)
            if cmp.visible() then
              cmp.select_next_item()
            elseif luasnip.expand_or_jumpable() then
              luasnip.expand_or_jump()
            else
              fallback()
            end
          end, { "i", "s" }),
          ["<S-Tab>"] = cmp.mapping(function(fallback)
            if cmp.visible() then
              cmp.select_prev_item()
            elseif luasnip.jumpable(-1) then
              luasnip.jump(-1)
            else
              fallback()
            end
          end, { "i", "s" }),
        }),

        formatting = {
          fields = { "menu", "abbr", "kind" },

          format = function(entry, vim_item)
            local kind = lspkind.cmp_format({
              mode = "symbol",
              maxwidth = 20,
            })(entry, vim_item)

            local menu = {
              codeium = "",
              nvim_lsp = "λ",
              luasnip = "⋗",
              buffer = "",
              path = "",
            }

            if entry.source.name == "codeium" then
              vim_item.kind_hl_group = "CmpItemKindCodeium"
            end

            kind.menu = " " .. (menu[entry.source.name] or "")

            return kind
          end,
        },

        sources = {
          { name = "nvim_lsp" },
          { name = "nvim_lua" },
          { name = "luasnip" },
          { name = "buffer" },
          { name = "path" },
          { name = "codeium" },
        },

        sorting = {
          priority_weight = 2,
          comparators = {
            function(entry1, entry2)
              local ai_sources = {
                codeium = true,
                windsurf = true,
              }

              if ai_sources[entry1.source.name] and not ai_sources[entry2.source.name] then
                return true
              elseif ai_sources[entry2.source.name] and not ai_sources[entry1.source.name] then
                return false
              end
            end,
            cmp.config.compare.score,
            cmp.config.compare.recently_used,
            cmp.config.compare.offset,
            cmp.config.compare.exact,
          },
        },

        performance = {
          max_view_entries = 12,
        },

        experimental = {
          ghost_text = true,
        },
      })
    end,
  },
}
