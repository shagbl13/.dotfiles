-- Diagnostics

vim.diagnostic.config({
    severity_sort = true,
    virtual_text = false,

    underline = {
        severity = vim.diagnostic.severity.ERROR,
    },

    float = {
        border = "rounded",
        source = "if_many",
    },

    signs = {
        text = {
            [vim.diagnostic.severity.ERROR] = "E",
            [vim.diagnostic.severity.WARN] = "W",
            [vim.diagnostic.severity.INFO] = "I",
            [vim.diagnostic.severity.HINT] = "H",
        },
    },
})


-- Completion

local cmp = require("cmp")
local luasnip = require("luasnip")

require("luasnip.loaders.from_vscode").lazy_load()

cmp.setup({
    snippet = {
        expand = function(args)
            luasnip.lsp_expand(args.body)
        end,
    },

    mapping = cmp.mapping.preset.insert({
        ["<C-Space>"] = cmp.mapping.complete(),
        ["<C-y>"] = cmp.mapping.confirm({ select = true }),

        ["<C-n>"] = cmp.mapping(function(fallback)
            if cmp.visible() then
                cmp.select_next_item()
            elseif luasnip.expand_or_jumpable() then
                luasnip.expand_or_jump()
            else
                fallback()
            end
        end, { "i", "s" }),

        ["<C-p>"] = cmp.mapping(function(fallback)
            if cmp.visible() then
                cmp.select_prev_item()
            elseif luasnip.jumpable(-1) then
                luasnip.jump(-1)
            else
                fallback()
            end
        end, { "i", "s" }),
    }),

    sources = cmp.config.sources({
        { name = "nvim_lsp" },
        { name = "luasnip" },
        { name = "path" },
        { name = "buffer" },
    }),
})


-- LSP capabilities

 local capabilities = require("cmp_nvim_lsp").default_capabilities()


-- LSP Keymaps

vim.api.nvim_create_autocmd("LspAttach", {
    group = vim.api.nvim_create_augroup("lsp-attach", { clear = true }),

    callback = function(event)
        local map = function(keys, func, desc, mode)
            vim.keymap.set(mode or "n", keys, func, {
                buffer = event.buf,
                desc = "LSP: " .. desc,
            })
        end

        map("gd", vim.lsp.buf.definition, "Goto Definition")
        map("gD", vim.lsp.buf.declaration, "Goto Declaration")
        map("gr", vim.lsp.buf.references, "References")
        map("gi", vim.lsp.buf.implementation, "Implementation")
        map("gt", vim.lsp.buf.type_definition, "Type Definition")

        map("K", vim.lsp.buf.hover, "Hover")
        map("<C-h>", vim.lsp.buf.signature_help, "Signature Help", "i")

        map("<leader>ca", vim.lsp.buf.code_action, "Code Action")
        map("<leader>rn", vim.lsp.buf.rename, "Rename")
        map("<leader>ws", vim.lsp.buf.workspace_symbol, "Workspace Symbol")

        map("<leader>F", function()
            vim.lsp.buf.format({ async = true })
        end, "Format")

        map("<leader>vd", vim.diagnostic.open_float, "Line Diagnostics")

        map("[d", function()
            vim.diagnostic.jump({ count = -1, float = true })
        end, "Previous Diagnostic")

        map("]d", function()
            vim.diagnostic.jump({ count = 1, float = true })
        end, "Next Diagnostic")
    end,
})


-- LSP Servers

vim.lsp.config("lua_ls", {
    capabilities = capabilities,

    settings = {
        Lua = {
            diagnostics = {
                globals = { "vim" },
            },

            workspace = {
                checkThirdParty = false,
            },

            completion = {
                callSnippet = "Replace",
            },
        },
    },
})

vim.lsp.config("clangd", {
    capabilities = capabilities,
})

vim.lsp.config("gopls", {
    capabilities = capabilities,
})

vim.lsp.config("html", {
    capabilities = capabilities,
    --
    filetypes = {
      "html",
    }
})

vim.lsp.config("cssls", {
    capabilities = capabilities,
})

vim.lsp.config("ts_ls", {
    capabilities = capabilities,
})

vim.lsp.config("intelephense", {
    capabilities = capabilities,
})

vim.lsp.config("ltex", {
    capabilities = capabilities,
})

vim.lsp.config("ols", {
    capabilities = capabilities,
})

vim.lsp.config("dartls", {
    capabilities = capabilities,
})
--
-- Laravel LSP
vim.lsp.config("laravel_lsp", {
    capabilities = capabilities,

    cmd = { "laravel-lsp" },

    filetypes = {
        "php",
        "blade",
    },

    root_dir = function(bufnr, on_dir)
        local root = vim.fs.root(bufnr, "artisan")

        if root then
            on_dir(root)
        end
    end,
})


vim.lsp.config("emmet_ls", {
    capabilities = capabilities,
    --
    --

    cmd = { "emmet-language-server", "--stdio"},
    filetypes = {
        "blade",
        "html",
        "htmldjango",
        "javascriptreact",
        "typescriptreact",
        "vue",
        "php",
        "astro",
        "css",
        "eruby",
        "htmldjango",
        "less",
        "sass",
        "scss",
        "svelte",
    },
})


-- Enable servers

vim.lsp.enable({
    "lua_ls",
    "clangd",
    "gopls",
    "html",
    "cssls",
    "ts_ls",
    "intelephense",
    "laravel_lsp",
    "ltex",
    "ols",
    "dartls",
    "emmet_ls",
})
