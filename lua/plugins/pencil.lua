return {
  {
    "preservim/vim-pencil",
    ft = { "markdown", "text" },
    cmd = { "Pencil", "PencilSoft", "PencilHard" },
    init = function()
      vim.g["pencil#wrapModeDefault"] = "soft"
      vim.g["pencil#textwidth"] = 80
    end,
    config = function()
      local enable = function()
        if vim.bo.filetype == "markdown" or vim.bo.filetype == "text" then
          vim.cmd("PencilSoft")
        end
      end

      enable()
      vim.api.nvim_create_autocmd({ "BufEnter", "FileType" }, {
        group = vim.api.nvim_create_augroup("pencil_init", { clear = true }),
        pattern = { "markdown", "text" },
        callback = enable,
      })
    end,
  },
}
