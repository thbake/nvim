local telescope = require("telescope")
telescope.setup({
  defaults = {
    file_ignore_patterns = { "%.pdf" },
  }
})
require("kanagawa").setup({
  transparent = false,
})
vim.cmd("colorscheme kanagawa-dragon")


