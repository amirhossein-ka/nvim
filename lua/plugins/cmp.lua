-- lua/plugins/cmp.lua (minor tweaks)
return {
  {
    "hrsh7th/nvim-cmp",
    event = "InsertEnter",
    dependencies = {
      "hrsh7th/cmp-nvim-lsp",
      "hrsh7th/cmp-buffer",
      "hrsh7th/cmp-path",
      "L3MON4D3/LuaSnip",
      "saadparwaiz1/cmp_luasnip",
      "rafamadriz/friendly-snippets",
      "onsails/lspkind.nvim",
    },
    config = function()
      local cmp = require("cmp")
      local luasnip = require("luasnip")
      local lspkind = require("lspkind") -- For icons
      require("luasnip.loaders.from_vscode").lazy_load()
      cmp.setup({
        snippet = { expand = function(args) luasnip.lsp_expand(args.body) end },
        mapping = cmp.mapping.preset.insert({
          ["<C-Space>"] = cmp.mapping.complete(),
          ["<CR>"]      = cmp.mapping.confirm({ behavior = cmp.ConfirmBehavior.Replace, select = true }),

          ["<Tab>"]     = cmp.mapping.select_next_item({ behavior = cmp.SelectBehavior.Select }),
          ["<S-Tab>"]   = cmp.mapping.select_prev_item({ behavior = cmp.SelectBehavior.Select }),

          ["<C-f>"]     = cmp.mapping(function(fallback)
            if luasnip.expand_or_locally_jumpable() then luasnip.expand_or_jump() else fallback() end
          end, { "i", "s" }),

          ["<C-b>"]     = cmp.mapping(function(fallback)
            if luasnip.jumpable(-1) then luasnip.jump(-1) else fallback() end
          end, { "i", "s" }),

          ["<C-j>"]     = cmp.mapping.scroll_docs(4),
          ["<C-k>"]     = cmp.mapping.scroll_docs(-4),
        }),
        sources = cmp.config.sources({
          { name = "nvim_lsp", max_item_count = 10 },
          { name = "luasnip",  max_item_count = 8 },
          { name = "path",     max_item_count = 5 },
          { name = "buffer",   max_item_count = 5 },
        }),
        formatting = {
          format = lspkind.cmp_format({ with_text = true, maxwidth = 50 }), -- Add icons
        },
        window = {
          completion = cmp.config.window.bordered({
            border = 'rounded', -- or 'single', 'double', 'shadow', 'solid'
            winhighlight = 'Normal:Normal,FloatBorder:CmpBorder,CursorLine:PmenuSel,Search:None',
            -- The winhighlight is very important — it prevents theme overrides from hiding border
          }),
          documentation = cmp.config.window.bordered({
            border = 'rounded',
            winhighlight = 'Normal:Normal,FloatBorder:CmpBorder',
          }),

        },
      })
    end,
  },
}
