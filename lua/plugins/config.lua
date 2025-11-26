local M = {}

function M.catppuccin()
  vim.g.catppuccin_flavour = "mocha"
  vim.cmd.colorscheme("catppuccin")
end

function M.neo_tree()
  vim.g.neo_tree_remove_legacy_commands = 1

  require("neo-tree").setup({
    filesystem = {
      follow_current_file = { enabled = true },
      hijack_netrw_behavior = "open_current",
    },
  })

  vim.keymap.set("n", "<leader>e", "<cmd>Neotree toggle<cr>", { desc = "Toggle Neo-tree" })
  vim.keymap.set("n", "<leader>o", "<cmd>Neotree focus<cr>", { desc = "Focus Neo-tree" })
end

function M.treesitter(_, opts)
  require("nvim-treesitter.configs").setup(opts)
end

return M
