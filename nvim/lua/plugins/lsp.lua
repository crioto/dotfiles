return {
  {
    "mason-org/mason-lspconfig.nvim",
    dependencies = {
      { "mason-org/mason.nvim", opts = {} },
      "neovim/nvim-lspconfig",
    },
    opts = {
      ensure_installed = {
        "clangd",
        "lua_ls",
      },
      -- Automatically calls vim.lsp.enable() for installed servers (Neovim 0.11+)
      automatic_enable = true,
    },
    config = function(_, opts)
      -- Configure clangd flags before mason-lspconfig enables it
      if vim.fn.has("nvim-0.11") == 1 then
        vim.lsp.config("clangd", {
          cmd = {
            "clangd",
            "--background-index",
            "--clang-tidy",
            "--header-insertion=iwyu",
            "--completion-style=detailed",
          },
        })
      end

      require("mason-lspconfig").setup(opts)

      -- Attach LSP keymaps when a language server connects to a buffer
      vim.api.nvim_create_autocmd("LspAttach", {
        callback = function(ev)
          local map_opts = { buffer = ev.buf }
          vim.keymap.set("n", "gd", vim.lsp.buf.definition, map_opts)
          vim.keymap.set("n", "gr", vim.lsp.buf.references, map_opts)
          vim.keymap.set("n", "K", vim.lsp.buf.hover, map_opts)
          vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, map_opts)
          vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, map_opts)
        end,
      })
    end,
  },
}
