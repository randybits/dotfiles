local shared_capabilities = {
    general = {
        positionEncodings = { "utf-16" },
    },
}

-- define LSP servers
local servers = {
    emmylua_ls = {
        cmd = { "emmylua_ls" },
        filetypes = { "lua" },
        root_markers = {{ ".emmyrc.json", ".luarc.json" }, ".git"},
        settings = {
            runtime = {
                version = "LuaJIT",
            },
        },
    },
    tsc = {
        cmd = { "tsc", "--lsp", "--stdio" },
        filetypes = { "javascript", "javascriptreact", "typescript", "typescriptreact" },
        root_markers = {{ "package.json", "tsconfig.json" }, ".git"},
        capabilities = shared_capabilities,
    },
    tailwindcss_language_server = {
        cmd = { "tailwindcss-language-server", "--stdio" },
        filetypes = { "javascript", "javascriptreact", "typescript", "typescriptreact" },
        root_markers = {"tailwind.config.js", "tailwind.config.ts", "postcss.config.js", ".git"},
        capabilities = shared_capabilities,
    },
}
-- enable LSP servers
for name, config in pairs(servers) do
    vim.lsp.config[name] = config
    vim.lsp.enable(name)
end
