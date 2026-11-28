return {
  {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000,
    config = function()
      require("catppuccin").setup({
        flavour = "macchiato", -- latte, frappe, macchiato, mocha
        auto_integrations = true,
        transparent_background = true,
        term_colors = true,

        styles = {
          comments = { "italic" },
          conditionals = { "italic" },
        }
      })
      vim.cmd.colorscheme("catppuccin")
    end,
  },
}
