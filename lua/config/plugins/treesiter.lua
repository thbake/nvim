return {
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    lazy = false,
    config = function()
      require("nvim-treesitter").setup {
        install_dir = vim.fn.stdpath('data') .. '/site',
        ensure_installed = {"c", "lua", "julia", "markdown", "typst", "vim"},
        highlight = { enable = true, additional_vim_regex_highlighting = false},
      }
    end,

  }
}
--return {
--  "nvim-treesitter/nvim-treesitter",
--  event = { "BufReadPre", "BufNewFile" },
--  build = ":TSUpdate",
--  config = function()
--    -- import nvim-treesitter plugin
--    local treesitter = require("nvim-treesitter")
--
--    -- configure treesitter
--    treesitter.setup({ -- enable syntax highlighting
--      highlight = {
--        enable = true,
--        ensure_installed = {"c", "lua", "markdown",  "vim"},
--      },
--    })
--  end
--}
