return {
  {

    'chomosuke/typst-preview.nvim',
    lazy    = false, -- or ft = 'typst'
    version = '1.*',
    opts    = {}, -- lazy.nvim will implicitly calls `setup {}`
    config = function()
      local preview = require("typst-preview")

      preview.setup({
        host = "127.0.0.1",
        open_cmd = 'firefox %s -P typst-preview --class typst-preview',
      })
    end
  },
}
