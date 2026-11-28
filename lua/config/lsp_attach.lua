-- Floating window styling for diagnostics
vim.diagnostic.config({
  float = { border = "rounded" },
})

-- Attach keymaps and autocommands when an LSP client attaches to a buffer
vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("UserLspConfig", {}),
  callback = function(args)
    local bufnr = args.buf
    local client = vim.lsp.get_client_by_id(args.data.client_id)
    if not client then return end

    -- Helper to map buffer-local LSP keys with descriptions for which-key
    local function map(mode, lhs, rhs, desc)
      vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, noremap = true, silent = true, desc = desc })
    end

    map("n", "gd", vim.lsp.buf.definition, "LSP: Go to Definition")
    map("n", "K", function() vim.lsp.buf.hover({ border = "rounded" }) end, "LSP: Hover Documentation")
    map("n", "gi", vim.lsp.buf.implementation, "LSP: Go to Implementation")
    map("n", "<leader>rn", vim.lsp.buf.rename, "LSP: Rename Symbol")
    map("n", "<leader>ca", vim.lsp.buf.code_action, "LSP: Code Action")
    map("n", "<leader>rr", vim.lsp.buf.references, "LSP: Show References")
    map("n", "<leader>dl", function() vim.diagnostic.open_float({ border = "rounded" }) end, "LSP: Line Diagnostics")
    map("n", "[d", vim.diagnostic.goto_prev, "LSP: Previous Diagnostic")
    map("n", "]d", vim.diagnostic.goto_next, "LSP: Next Diagnostic")

    -- Auto-format on save if server supports it (scoped to avoid duplicate runs)
    if client:supports_method("textDocument/formatting") then
      local format_grp = vim.api.nvim_create_augroup("LspFormat_" .. bufnr, { clear = true })
      vim.api.nvim_create_autocmd("BufWritePre", {
        group = format_grp,
        buffer = bufnr,
        callback = function()
          vim.lsp.buf.format({ bufnr = bufnr, async = false })
        end,
      })
    end

    -- Highlight references on cursor hold (optional)
    if client:supports_method("textDocument/documentHighlight") then
      local highlight_grp = vim.api.nvim_create_augroup("LspHighlight_" .. bufnr, { clear = true })
      vim.api.nvim_create_autocmd({ "CursorHold", "CursorHoldI" }, {
        group = highlight_grp,
        buffer = bufnr,
        callback = vim.lsp.buf.document_highlight,
      })
      vim.api.nvim_create_autocmd({ "CursorMoved", "CursorMovedI" }, {
        group = highlight_grp,
        buffer = bufnr,
        callback = vim.lsp.buf.clear_references,
      })
    end
  end,
})
