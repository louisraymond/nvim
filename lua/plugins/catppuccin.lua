local config = require("plugins.config")

return {
  {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000,
    config = config.catppuccin,
  },
}
