local servers = { 'lua_ls' }

vim.lsp.config('lua_ls', {
  settings = {
    Lua = {
      runtime = { version = 'LuaJIT' },
      workspace = {
        library = {
          vim.fn.expand('$VIMRUNTIME/lua'),
          '${3rd}/luv/library',
          vim.fn.stdpath('data') .. '/site/pack/deps/start/mini.nvim',
        },
      },
    },
  },
})

vim.lsp.enable(servers)
