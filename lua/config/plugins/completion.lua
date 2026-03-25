return {
  {
    'saghen/blink.cmp',
    dependencies = { 'rafamadriz/friendly-snippets' },
    version = '1.*',
    opts = {
      keymap = {
        ["<C-k>"] = { "select_prev", "fallback" },
        ["<C-j>"] = { "select_next", "fallback" },
      },

      appearance = {
        nerd_font_variant = 'mono'
      },

      completion = {
        documentation = { auto_show = true } ,
        list = {selection = { preselect = false, auto_insert = true } },
      },

      fuzzy = { implementation = "prefer_rust_with_warning" },
      signature = {enabled = true},
    },
    opts_extend = { "sources.default" }
  }
}
