return {
  "folke/snacks.nvim",
  priority = 1000,
  lazy = false,
  opts = {
    picker = { enabled = true },
    lazygit = { enabled = true },
    gitbrowse = { enabled = true },
  },
  keys = {
    -- Buffers
    { "<leader>bb", function() Snacks.picker.buffers() end, desc = "Buffer: Select buffer" },
    { "<leader>,", function() Snacks.picker.buffers() end, desc = "Buffers" },

    -- Diagnostics
    { "<leader>dd", function() Snacks.picker.diagnostics() end, desc = "Diagnostics: Workspace" },
    { "<leader>db", function() Snacks.picker.diagnostics_buffer() end, desc = "Diagnostics: Buffer" },

    -- Git & Lazygit
    { "<leader>gg", function() Snacks.lazygit() end, desc = "Lazygit" },
    { "<leader>gs", function() Snacks.picker.git_status() end, desc = "Git Status" },
    { "<leader>gb", function() Snacks.picker.git_branches() end, desc = "Git Branches" },
    { "<leader>gl", function() Snacks.picker.git_log() end, desc = "Git Log" },
    { "<leader>gf", function() Snacks.picker.git_log_file() end, desc = "Git Log File" },
    { "<leader>gd", function() Snacks.picker.git_diff() end, desc = "Git Diff (Hunks)" },
    { "<leader>gS", function() Snacks.picker.git_stash() end, desc = "Git Stash" },
    { "<leader>gB", function() Snacks.gitbrowse() end, mode = { "n", "v" }, desc = "Git Browse" },
  },
}
