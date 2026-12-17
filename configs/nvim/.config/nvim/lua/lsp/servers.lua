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
}

-- enable LSP servers
for name, config in pairs(servers) do
    vim.lsp.config[name] = config
    vim.lsp.enable(name)
end
