return {
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",

    opts = {
      -- parsers you want installed automatically
      ensure_installed = { "lua", "vim", "vimdoc", "bash", "markdown" },
      highlight = { enable = true },
      indent = { enable = true },
    },

    config = function(_, opts)
      require("nvim-treesitter.configs").setup(opts)
    end,
  },
}

