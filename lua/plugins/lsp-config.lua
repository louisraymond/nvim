 return {
  {
    "williamboman/mason.nvim",
    lazy = false,
    config = function()
      require("mason").setup()
    end,
  },
  {
    "williamboman/mason-lspconfig.nvim",
    lazy = false,
    opts = {
      -- correct key is `automatic_installation`
      automatic_installation = true,
      ensure_installed = {
        "ts_ls",
        "lua_ls",
        "html",
        "solargraph",
      },
    },
  },
  {
    "neovim/nvim-lspconfig",
    lazy = false,
    config = function()
      local capabilities = require("cmp_nvim_lsp").default_capabilities()

      -- buffer-local keymaps for all LSPs
      local function on_attach(_, bufnr)
        local map = function(mode, lhs, rhs)
          vim.keymap.set(mode, lhs, rhs, { buffer = bufnr })
        end

        map("n", "K", vim.lsp.buf.hover)
        map("n", "<leader>gd", vim.lsp.buf.definition)
        map("n", "<leader>gr", vim.lsp.buf.references)
        map("n", "<leader>ca", vim.lsp.buf.code_action)
      end

      -- per-server extra config
      local servers = {
        ts_ls = {},           -- was tsserver
        solargraph = {},
        html = {},
        lua_ls = {
          settings = {
            Lua = {
              diagnostics = { globals = { "vim" } },
            },
          },
        },
      }

      -- new-style setup: vim.lsp.config + vim.lsp.enable
      for name, extra in pairs(servers) do
        vim.lsp.config(name, vim.tbl_deep_extend("force", {
          capabilities = capabilities,
          on_attach = on_attach,
        }, extra))

        vim.lsp.enable(name)
      end
    end,
  },
}
