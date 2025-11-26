-- Aggregate all plugin specs in one place
local modules = {
  require("plugins.catppuccin"),
  require("plugins.neo-tree"),
  require("plugins.telescope"),
  require("plugins.treesitter"),
}

local plugins = {}
for _, specs in ipairs(modules) do
  vim.list_extend(plugins, specs)
end

return plugins
