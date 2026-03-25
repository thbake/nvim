return {
  {
    "neovim/nvim-lspconfig",
    config = function()
      local capabilities = require("blink.cmp").get_lsp_capabilities()
      vim.lsp.enable({
        "julials",
        "lua_ls",
        "tinymist",
      })
      local keymap = vim.keymap -- for conciseness
      keymap.set("n", "K", vim.lsp.buf.hover, {desc = "Hover"})
      keymap.set("n", "gd", vim.lsp.buf.definition, {desc = "Go to definition"})
    end,
  }
}
