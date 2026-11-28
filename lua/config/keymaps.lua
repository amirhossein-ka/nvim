-- lua/config/keymaps.lua
local map = vim.keymap.set

-- ============================================================================
-- Buffer Management Keymaps
-- ============================================================================

-- Navigation
map("n", "]b", "<cmd>bnext<CR>", { desc = "Buffer: Next buffer" })
map("n", "[b", "<cmd>bprevious<CR>", { desc = "Buffer: Previous buffer" })
map("n", "<leader>bn", "<cmd>bnext<CR>", { desc = "Buffer: Next buffer" })
map("n", "<leader>bp", "<cmd>bprevious<CR>", { desc = "Buffer: Previous buffer" })

-- Creation & Deletion
map("n", "<leader>bc", "<cmd>enew<CR>", { desc = "Buffer: New (create empty)" })
map("n", "<leader>bd", "<cmd>bdelete<CR>", { desc = "Buffer: Close / delete current" })
map("n", "<leader>bo", "<cmd>%bd|e#|bd#<CR>", { desc = "Buffer: Close all other buffers" })
map("n", "<leader>bl", "<cmd>ls<CR>", { desc = "Buffer: List open buffers" })
