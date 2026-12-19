-- oil.nvim invoke
vim.keymap.set("n", "_", "<CMD>Oil<CR>", { desc = "Open parent directory" })

-- trouble.nvim cmds
vim.keymap.set("n", "<leader>xx", "<cmd>Trouble diagnostics toggle<cr>", { desc = "Diagnostics (Trouble)" })
vim.keymap.set("n", "<leader>xX", "<cmd>Trouble diagnostics toggle filter.buf=0<cr>", { desc = "Buffer Diagnostics (Trouble)" })
vim.keymap.set("n", "<leader>cs", "<cmd>Trouble symbols toggle focus=false<cr>", { desc = "Symbols (Trouble)" })
vim.keymap.set("n", "<leader>cl", "<cmd>Trouble lsp toggle focus=false win.position=right<cr>", { desc = "LSP Definitions / references / ... (Trouble)" })
vim.keymap.set("n", "<leader>xL", "<cmd>Trouble loclist toggle<cr>", { desc = "Location List (Trouble)" })
vim.keymap.set("n", "<leader>xQ", "<cmd>Trouble qflist toggle<cr>", { desc = "Quickfix List (Trouble)" })

-- moving between splits
vim.keymap.set("n", "<C-h>", "<C-w><C-h>", { desc = "Move focus to the left window" })
vim.keymap.set("n", "<C-l>", "<C-w><C-l>", { desc = "Move focus to the right window" })
vim.keymap.set("n", "<C-j>", "<C-w><C-j>", { desc = "Move focus to the lower window" })
vim.keymap.set("n", "<C-k>", "<C-w><C-k>", { desc = "Move focus to the upper window" })

-- lsp actions
vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(event)
    local opts = { buffer = event.buf }

    vim.keymap.set("n", "<leader>gd", vim.lsp.buf.definition, vim.tbl_extend("force", opts, { desc = "Goto Definition" }))
    vim.keymap.set("n", "<leader>gr", vim.lsp.buf.references, vim.tbl_extend("force", opts, { desc = "Goto References" }))
    vim.keymap.set({ "n", "v" }, "<leader>fd", function()
      vim.lsp.buf.format({ async = true })
    end, vim.tbl_extend("force", opts, { desc = "Format Buffer" }))
  end,
})

-- suggestions keybinds (using blink)
local blink = require("blink.cmp")

vim.keymap.set("i", "<A-i>", function()
    blink.show()
end)

vim.keymap.set("i", "<C-p>", function()
    if blink.is_visible() then
        blink.select_prev()
    else
        return "<C-p>"
    end
end, { expr = true })

vim.keymap.set("i", "<C-n>", function()
    if blink.is_visible() then
        blink.select_next()
    else
        return "<C-n>"
    end
end, { expr = true })

vim.keymap.set("i", "<CR>", function()
    if blink.is_visible() then
        blink.accept()
    else
        return "<CR>"
    end
end, { expr = true })
