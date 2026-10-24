-- This file can be loaded by calling `lua require('plugins')` from your init.vim

-- Only required if you have packer configured as `opt`

vim.cmd.packadd('packer.nvim')

return require('packer').startup(function(use)
    -- Packer can manage itself
    use 'wbthomason/packer.nvim'

    use {
        'nvim-telescope/telescope.nvim', tag = '*',
        -- or                            , branch = '0.1.x',
        requires = { { 'nvim-lua/plenary.nvim' } }
    }

use {
    'nvim-flutter/flutter-tools.nvim',
    requires = {
        'nvim-lua/plenary.nvim',
        'stevearc/dressing.nvim', -- optional for vim.ui.select
    },
}

    use { "ellisonleao/gruvbox.nvim" }
    use("folke/tokyonight.nvim")
    use("catppuccin/nvim")

    use {
      'nvim-lualine/lualine.nvim',
      requires = { 'nvim-tree/nvim-web-devicons', opt = true }
    }

    use {
      "adalessa/laravel.nvim",
      requires = {
        "nvim-telescope/telescope.nvim",
        "tpope/vim-dotenv",
        "MunifTanjim/nui.nvim",
        "nvimtools/none-ls.nvim",
      },
      cmd = { "Sail", "Artisan", "Composer", "Npm", "Yarn", "Laravel" },
      config = function ()
        require("laravel").setup{}
      end
    }

    use {
      "windwp/nvim-autopairs",
      event = "InsertEnter",
      config = function()
        require("nvim-autopairs").setup {}
      end
    }


    use({
      "kylechui/nvim-surround",
      tag = "*", -- Use for stability; omit to use `main` branch for the latest features
      config = function()
        require("nvim-surround").setup({
          -- Configuration here, or leave empty to use defaults
        })
      end
    })

--    use({
--
--        'rose-pine/neovim',
--        as = 'rose-pine',
--    })

    use({
        "folke/trouble.nvim",
        config = function()
            require("trouble").setup {
                icons = false,
                -- your configuration comes here
                -- or leave it empty to use the default settings
                -- refer to the configuration section below
            }
        end
    })


    use({"nvim-treesitter/nvim-treesitter", tag="*"})
    use("nvim-treesitter/playground")
    use({
      "theprimeagen/harpoon",
      --branch = "harpoon2"
    })
    use("theprimeagen/refactoring.nvim")
    use("mbbill/undotree")
    use("tpope/vim-fugitive")
    use("nvim-treesitter/nvim-treesitter-context");

--    use {
--        'VonHeikemen/lsp-zero.nvim',
--        requires = {
--            -- LSP Support
--            { 'neovim/nvim-lspconfig' },
--            { 'mason-org/mason.nvim' },
--            { 'mason-org/mason-lspconfig.nvim' },
--
--            -- Autocompletion
--            { 'hrsh7th/nvim-cmp' },
--            { 'hrsh7th/cmp-buffer' },
--            { 'hrsh7th/cmp-path' },
--            { 'saadparwaiz1/cmp_luasnip' },
--            { 'hrsh7th/cmp-nvim-lsp' },
--            { 'hrsh7th/cmp-nvim-lua' },
--
--            -- Snippets
--            { 'L3MON4D3/LuaSnip' },
--            { 'rafamadriz/friendly-snippets' },
--        }
--    }

    use{
      "neovim/nvim-lspconfig",
      tag="*"
    }

    use 'hrsh7th/nvim-cmp'
    use 'hrsh7th/cmp-nvim-lsp'
    use 'hrsh7th/cmp-buffer'
    use 'hrsh7th/cmp-path'

    use 'L3MON4D3/LuaSnip'
    use 'saadparwaiz1/cmp_luasnip'
    use 'rafamadriz/friendly-snippets'
    --use("folke/zen-mode.nvim")
end)
