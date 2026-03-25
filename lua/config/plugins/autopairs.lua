return {
  {
    'windwp/nvim-autopairs',
    event = "InsertEnter",
    config = function()
    local npairs = require("nvim-autopairs")
    local Rule = require("nvim-autopairs.rule")
    npairs.setup({
      check_ts = true,
      disable_filetype = { "TelescopePrompt", "vim" },
    })
    npairs.add_rules({
          Rule("$", "$", "typst")
            :with_pair(function(opts)
              -- don't autopair if there's already a $ after cursor
              return opts.next_char ~= "$"
            end)
            :with_move(function(opts)
              return opts.char == "$"
            end)
            :with_del(function(opts)
              return opts.prev_char == "$"
            end)
            :with_cr(function()
              return false
            end),
        })
  end,
  }
}
