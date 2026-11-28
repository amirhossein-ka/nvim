return {
  {
    "mason-org/mason.nvim",
    opts = {
      -- Add any Mason opts, e.g., UI tweaks
      ui = { border = "rounded" },
    },
  },
  {
    "mason-org/mason-lspconfig.nvim",
    dependencies = {
      "mason-org/mason.nvim",
      "neovim/nvim-lspconfig",
      "hrsh7th/cmp-nvim-lsp",
    },
    opts = {
      ensure_installed = { "lua_ls", "gopls" }, -- Add more as needed, e.g., "rust_analyzer", "pyright"
      automatic_installation = true,            -- Auto-installs on first use if missing
    },
    config = function(_, opts)
      -- Apply nvim-cmp capabilities to all LSP servers
      local capabilities = require("cmp_nvim_lsp").default_capabilities()
      vim.lsp.config("*", {
        capabilities = capabilities,
      })

      require("mason-lspconfig").setup(opts)
    end,
  },
  "neovim/nvim-lspconfig",
}
