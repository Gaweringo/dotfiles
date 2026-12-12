return {
  {
    'kanagawa-community/neovim',
    lazy = false,
    priority = 1000,
    opts = {
      compile = true,
      -- transparent = true, -- do not set background color
      colors = { theme = {
        wave = { ui = { bg = "none", bg_gutter = "none" } },
        dragon = { ui = { bg = "none", bg_gutter = "none" } },
      } },
      overrides = function(colors) -- add/modify highlights
        local theme = colors.theme
        return {
          MCursor = { fg = "#1f1f28", bg = "#ffa066", bold = true },
          -- Dim gutter background for treesitter-context line numbers
          TreesitterContextLineNumber = { bg = theme.ui.bg_dim, fg = theme.ui.nontext, italic = true },
        }
      end,
    },
    build = ':KanagawaCompile',
    config = function(_, opts)
      require('kanagawa').setup(opts)
      vim.cmd.colorscheme 'kanagawa'
    end,
  },
  {
      "slugbyte/lackluster.nvim",
      lazy = false,
      priority = 1000,
      opts = {
        tweak_background = {
          normal = 'none'
        }
      }
  },
  {
    'blazkowolf/gruber-darker.nvim',
    lazy = false,
    priority = 1000,
    init = function()
      -- Fix cursor readability
      -- vim.cmd [[
      --   highlight Cursor guifg=#181818
      --   highlight NormalCursor guifg=#181818
      --   highlight TermCursor guifg=#181818
      --   highlight lCursor guifg=#181818
      --   highlight CursorIM guifg=#181818
      --   ]]
      -- Transparent background
      -- vim.cmd [[
      --   highlight Normal guibg=none
      --   highlight NonText guibg=none
      --   highlight Normal ctermbg=none
      --   highlight NonText ctermbg=none
      --   ]]
    end,
  }
}
