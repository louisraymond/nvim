return {
  {
    "christoomey/vim-tmux-navigator",
    cmd = {
      "TmuxNavigateLeft",
      "TmuxNavigateDown",
      "TmuxNavigateUp",
      "TmuxNavigateRight",
      "TmuxNavigatePrevious",
      "TmuxNavigatorProcessList",
    },
    keys = {
      { "<C-h>", "<cmd>TmuxNavigateLeft<CR>",  mode = { "n", "t" }, desc = "Tmux left" },
      { "<C-j>", "<cmd>TmuxNavigateDown<CR>",  mode = { "n", "t" }, desc = "Tmux down" },
      { "<C-k>", "<cmd>TmuxNavigateUp<CR>",    mode = { "n", "t" }, desc = "Tmux up" },
      { "<C-l>", "<cmd>TmuxNavigateRight<CR>", mode = { "n", "t" }, desc = "Tmux right" },
      { "<C-\\>", "<cmd>TmuxNavigatePrevious<CR>", mode = { "n", "t" }, desc = "Tmux prev" },
    },
  },
}

