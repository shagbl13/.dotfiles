-- Register Blade parser BEFORE Treesitter setup
local parser_config = require("nvim-treesitter.parsers").get_parser_configs()

parser_config.blade = {
    install_info = {
        url = "https://github.com/emranmr/tree-sitter-blade",
        files = { "src/parser.c" },
        branch = "main",
    },
    filetype = "blade",
}

-- Detect Laravel Blade files
vim.filetype.add({
    pattern = {
        [".*%.blade%.php"] = "blade",
    },
})

require("nvim-treesitter.configs").setup({
    ensure_installed = {
        "html",
        "css",
        "go",
        "php",
        "c",
        "javascript",
        "typescript",
        "lua",
        "blade",
    },

    sync_install = false,
    auto_install = false,

    highlight = {
        enable = true,
        additional_vim_regex_highlighting = false,
    },
})
