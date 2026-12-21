
-- luacheck: globals vim

local default_capabilities = require('cmp_nvim_lsp').default_capabilities()
local au = require('utils.au')

local on_attach = function(client, bufnr) -- luacheck: ignore 212
    -- Mappings
    local opts = { noremap = true, silent = true, buffer = bufnr }

    vim.keymap.set('n', 'gd', vim.lsp.buf.definition, opts)
    vim.keymap.set('n', '<space>f', function()
        vim.lsp.buf.format({ async = true })
    end, opts)

    au.group('Format', function(g)
        g.BufWritePre = {
            '<buffer>',
            vim.lsp.buf.format
        }
    end)
end

-- Shared configuration
local common = {
    on_attach = on_attach,
    capabilities = default_capabilities,
}

-- clangd
vim.lsp.config('clangd', common)

-- CMake
vim.lsp.config('cmake', common)

-- Pyright
vim.lsp.config('pyright', common)

-- Rust Analyzer
vim.lsp.config('rust_analyzer', {
    on_attach = on_attach,
    capabilities = default_capabilities,
    settings = {
        ["rust-analyzer"] = {
            cargo = {
                autoreload = true
            },
            flags = {
                exit_timeout = 0,
            },
            checkOnSave = {
                command = "clippy"
            },
        }
    },
})

-- Fortran (previously commented out)
-- vim.lsp.config('fortls', common)

-- Enable language servers
vim.lsp.enable({
    'clangd',
    'cmake',
    'pyright',
    'rust_analyzer',
})

