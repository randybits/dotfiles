-- install(if not) plugins
vim.pack.add({
  { src = 'https://github.com/nvim-mini/mini.nvim', version = 'stable' },
  'https://github.com/vague-theme/vague.nvim',
  'https://github.com/stevearc/oil.nvim',
  'https://github.com/nvim-treesitter/nvim-treesitter',
  'https://github.com/nvim-telescope/telescope.nvim',
  'https://github.com/folke/trouble.nvim',
  { src = 'https://github.com/saghen/blink.cmp', version = vim.version.range("^1")},
})

-- activating plugins
require("mini.pairs").setup()
require("mini.statusline").setup()
require("mini.icons").setup()
require("trouble").setup()
require("oil").setup({
    columns = {
        "icon",
    },
    view_options = {
        show_hidden = false,
    }
})
require("blink.cmp").setup({
    keymap = { preset = "none" },
    appearance = {
        nerd_font_variant = "mono",
    },
    completion = {
        menu = { auto_show = false, },
        documentation = { auto_show = false },
    },
    sources = {
        default = { "lsp", "path", "snippets", "buffer" },
    },
    fuzzy = { implementation = "prefer_rust_with_warning" },
})
require('vague').setup({
  transparent = true,
  bold = true, -- Disable bold globally
  italic = true, -- Disable italic globally
  on_highlights = function(_hl, _colors) end,
})

-- applying colorscheme
vim.cmd.colorscheme('vague')
