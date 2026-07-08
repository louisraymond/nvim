return {
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
      -- Live prefix hints appear after a short, deliberate pause (ms).
      delay = 300,
      -- Name the leader prefixes so the popup groups read in plain English.
      -- Several of these keys are both a standalone action AND a prefix
      -- (<leader>g runs TestVisit but fronts gd/gr/gf; <leader>o focuses Neo-tree
      -- but fronts the octo maps; <leader>t runs TestNearest but fronts tw). That
      -- is fine: which-key waits timeoutlen before firing the bare action.
      spec = {
        { "<leader>f", group = "find" },
        { "<leader>g", group = "goto / format" },
        { "<leader>o", group = "github / tree" },
        { "<leader>c", group = "code" },
        { "<leader>t", group = "test" },
        { "<leader>z", group = "zen" },
      },
    },
  },
}
