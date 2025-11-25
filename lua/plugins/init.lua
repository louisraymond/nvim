local plugin_modules = {
  require("plugins.catppuccin"),
  require("plugins.telescope"),
  require("plugins.treesitter"),
  require("plugins.neo-tree"),
}

local plugins = {}
for _, entries in ipairs(plugin_modules) do
  vim.list_extend(plugins, entries)
end

return plugins
