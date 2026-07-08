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

      -- buffer-local keymaps for all LSPs. The desc is what the <leader>?
      -- cheatsheet shows for these rows; without it the picker falls back to the
      -- callback's source location, which reads as noise.
      local function on_attach(_, bufnr)
        local map = function(mode, lhs, rhs, desc)
          vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc })
        end

        map("n", "K", vim.lsp.buf.hover, "LSP: hover docs")
        map("n", "<leader>gd", vim.lsp.buf.definition, "LSP: go to definition")
        map("n", "<leader>gr", vim.lsp.buf.references, "LSP: references")
        map("n", "<leader>ca", vim.lsp.buf.code_action, "LSP: code action")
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
