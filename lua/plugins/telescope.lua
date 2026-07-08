return {
  {
    "nvim-telescope/telescope-ui-select.nvim",
  },
  {
    "nvim-telescope/telescope.nvim",
    tag = "v0.1.9",
    dependencies = { "nvim-lua/plenary.nvim" },
    config = function()
      require("telescope").setup({
        extensions = {
          ["ui-select"] = {
            require("telescope.themes").get_dropdown({}),
          },
        },
      })
      local builtin = require("telescope.builtin")
      local actions = require("telescope.actions")
      vim.keymap.set("n", "<C-p>", builtin.find_files, { desc = "Find files" })
      vim.keymap.set("n", "<leader>fg", builtin.live_grep, { desc = "Live grep" })
      vim.keymap.set("n", "<leader><leader>", builtin.oldfiles, { desc = "Recent files" })

      -- <leader>? : a searchable modal cheatsheet of every documented keybinding,
      -- synced live to the real keymap table (globals + the current buffer's
      -- buffer-local LSP maps). It opens in normal mode so hjkl work immediately:
      --   j / k          move
      --   l  or  <CR>    inspect the selected map + copy its lhs (stays open)
      --   i  or  /       fuzzy-search (matches mode + lhs + desc)
      --   <C-y>          run the selected map (normal-mode maps only)
      --   h / q / <Esc>  close
      -- The desc filter turns "every global map" into "my documented maps"; drop
      -- `filter` and `show_plug` below for the raw everything-view. LSP rows only
      -- appear when opened from an LSP-attached buffer (the picker reads buffer 0
      -- live, so open it from a code buffer for the most complete list).
      local themes = require("telescope.themes")
      local action_state = require("telescope.actions.state")

      -- Read-only "learn this binding": copy the lhs, report it, leave picker open.
      local function inspect_keymap()
        local entry = action_state.get_selected_entry()
        if not entry then
          return
        end
        local lhs = entry.lhs or (entry.value and entry.value.lhs) or ""
        local mode = entry.mode or (entry.value and entry.value.mode) or "?"
        local desc = entry.desc or ""
        if lhs ~= "" then
          pcall(vim.fn.setreg, "+", lhs)
          pcall(vim.fn.setreg, '"', lhs)
        end
        local line = "[" .. mode .. "]  " .. lhs
        if desc ~= "" then
          line = line .. "   " .. desc
        end
        vim.notify(line .. "   (lhs copied)", vim.log.levels.INFO, { title = "Keymap" })
      end

      -- Opt-in, mode-guarded execution: only feed keys for normal-mode maps, so a
      -- visual/insert/command lhs can't misfire into the buffer under the picker.
      local function run_keymap(prompt_bufnr)
        local entry = action_state.get_selected_entry()
        if not entry or not entry.value then
          return
        end
        if entry.value.mode ~= "n" then
          vim.notify("Only normal-mode maps can be run from the cheatsheet", vim.log.levels.WARN)
          return
        end
        actions.close(prompt_bufnr)
        local keys = vim.api.nvim_replace_termcodes(entry.value.lhs, true, false, true)
        vim.api.nvim_feedkeys(keys, "t", true)
      end

      vim.keymap.set("n", "<leader>?", function()
        builtin.keymaps(themes.get_dropdown({
          previewer = false,
          prompt_title = "Keymaps  ·  j/k move · l inspect · i,/ search · Ctrl-y run · h/esc close",
          layout_config = { width = 0.7, height = 0.85 },
          show_plug = false,
          filter = function(km)
            return km.desc ~= nil and km.desc ~= ""
          end,
          initial_mode = "normal",
          attach_mappings = function(_, map)
            map("n", "l", inspect_keymap)
            map("n", "<CR>", inspect_keymap)
            map("i", "<CR>", inspect_keymap)
            -- `/` mirrors `i`: both drop into telescope's insert-mode fuzzy search.
            -- Without this, normal-mode `/` would fall through to Vim's native
            -- command-line search over the one-line prompt and never filter results.
            map("n", "/", function()
              vim.cmd("startinsert")
            end)
            map("n", "<C-y>", run_keymap)
            map("i", "<C-y>", run_keymap)
            map("n", "h", actions.close)
            map("n", "q", actions.close)
            return true
          end,
        }))
      end, { desc = "Show all keybindings (cheatsheet)" })

      require("telescope").load_extension("ui-select")
    end,
  },
}
