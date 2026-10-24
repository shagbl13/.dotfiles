require("maps")
require("sets")
-- require("lsp")
--
--


vim.lsp.config['lua_ls'] = {
  cmd = { 'lua-language-server' },
  filetypes = { 'lua' },

  root_dir = function(bufnr, on_dir)
    local root = vim.fs.root(bufnr, {
      '.luarc.json',
      '.luarc.jsonc',
      '.git',
    })

    if root then
      on_dir(root)
    end
  end,

  settings = {
    Lua = {
      runtime = {
        version = 'LuaJIT',
      },
      diagnostics = {
        globals = { 'vim' },
      },
      workspace = {
        checkThirdParty = false,
      },
      telemetry = {
        enable = false,
      },
    },
  },
}


vim.lsp.config['gopls'] = {
  cmd = { 'gopls' },
  filetypes = { 'go', 'gomod', 'gowork', 'gotmpl' },

  root_dir = function(bufnr, on_dir)
    local root = vim.fs.root(bufnr, {
      "go.mod",
      "go.work",
    })

    if root then
      on_dir(root)
    end
  end,

  settings = {
    gopls = {
      semanticTokens = true,
      completeUnimported = false,
      usePlaceholders = true,
      analyses = {
        unusedparams = true,
      },
    },
  },
}

vim.lsp.config['intelephense'] = {
  cmd = { 'intelephense', '--stdio' },
  filetypes = {
    'php',
    'blade',
  },

  root_dir = function(bufnr, on_dir)
    local root = vim.fs.root(bufnr, {
      'composer.json',
      'artisan',
      'symfony.lock',
      '.git',
    })

    if root then
      on_dir(root)
    end
  end,

  settings = {
    intelephense = {
      files = {
        maxSize = 1000000,
      },
      environment = {
        phpVersion = "8.3",
      },
      diagnostics = {
        enable = true,
      },
    },
  },
}


-- Javascript / Typescript
vim.lsp.config['ts_ls'] = {
  cmd = { 'typescript-language-server', '--stdio' },

  filetypes = {
    'javascript',
    'javascriptreact',
    'typescript',
    'typescriptreact',
  },

  root_dir = function(bufnr, on_dir)
    local root = vim.fs.root(bufnr, {
      'package.json',
      'tsconfig.json',
      'jsconfig.json',
      '.git',
    })

    if root then
      on_dir(root)
    end
  end,
}


-- C / C++
vim.lsp.config['clangd'] = {
  cmd = { 'clangd' },

  filetypes = {
    'c',
    'cpp',
    'objc',
    'objcpp',
  },

  root_dir = function(bufnr, on_dir)
    local root = vim.fs.root(bufnr, {
      'compile_commands.json',
      'compile_flags.txt',
      '.git',
    })

    if root then
      on_dir(root)
    end
  end,
}


-- Odin
vim.lsp.config['ols'] = {
  cmd = { 'ols' },

  filetypes = {
    'odin',
  },

  root_dir = function(bufnr, on_dir)
    local root = vim.fs.root(bufnr, {
      'ols.json',
      'odin.json',
      '.git',
    })

    if root then
      on_dir(root)
    end
  end,
}


-- HTML
vim.lsp.config['html'] = {
  cmd = { 'vscode-html-language-server', '--stdio' },

  filetypes = {
    'html',
    'blade',
  },

  root_dir = function(bufnr, on_dir)
    local root = vim.fs.root(bufnr, {
      'package.json',
      '.git',
    })

    if root then
      on_dir(root)
    end
  end,
}


-- CSS
vim.lsp.config['cssls'] = {
  cmd = { 'vscode-css-language-server', '--stdio' },

  filetypes = {
    'css',
    'scss',
    'less',
  },

  root_dir = function(bufnr, on_dir)
    local root = vim.fs.root(bufnr, {
      'package.json',
      '.git',
    })

    if root then
      on_dir(root)
    end
  end,
}


-- Enable all
vim.lsp.enable({
  'intelephense',
  'ts_ls',
  'clangd',
  'ols',
  'html',
  'cssls',
})

vim.opt.completeopt = { "menu", "menuone", "noselect" }

vim.api.nvim_create_autocmd('LspAttach', {
  callback = function(event)
    local client = vim.lsp.get_client_by_id(event.data.client_id)

    if client and client:supports_method("textDocument/completion") then
      vim.lsp.completion.enable(true, client.id, event.buf, {
        autotrigger = true,
      })
    end

    local opts = { buffer = event.buf, silent = true }

    vim.keymap.set('n', 'gd', vim.lsp.buf.definition, opts)
    vim.keymap.set('n', 'K', vim.lsp.buf.hover, opts)

    vim.keymap.set('n', 'gi', vim.lsp.buf.implementation, opts)
    vim.keymap.set('n', 'gr', vim.lsp.buf.references, opts)

    vim.keymap.set('n', '<leader>rn', vim.lsp.buf.rename, opts)
    vim.keymap.set('n', '<leader>ca', vim.lsp.buf.code_action, opts)

    vim.keymap.set('n', '<leader>ws', vim.lsp.buf.workspace_symbol, opts)

    vim.keymap.set('n', '<leader>rn', vim.lsp.buf.rename, opts)
    vim.keymap.set('n', '<leader>ca', vim.lsp.buf.code_action, opts)
  end,
})

vim.api.nvim_create_autocmd("TextChangedI", {
  callback = function()
    local col = vim.fn.col(".") - 1
    local line = vim.fn.getline(".")

    local word = line:sub(1, col):match("[%w_]+$")

    if word and #word >= 2 then
      vim.lsp.completion.get()
    end
  end,
})
