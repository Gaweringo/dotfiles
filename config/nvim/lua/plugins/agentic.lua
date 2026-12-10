return {
  'carlos-algms/agentic.nvim',

  opts = {
    provider = 'codex-acp',

    windows = {
      position = 'right',
      width = '35%',
    },

    keymaps = {
      prompt = {
        submit = {
          '<CR>',
          {
            '<C-s>',
            mode = { 'n', 'i', 'v' },
          },
          {
            '<C-CR>',
            mode = { 'n', 'i', 'v' },
          },
        },
      },
    },
  },

  keys = {
    {
      '<leader>aa',
      function()
        require('agentic').toggle()
      end,
      mode = { 'n', 'v' },
      desc = 'Toggle AI Chat',
    },
    {
      '<leader>as',
      function()
        require('agentic').add_selection_or_file_to_context()
      end,
      mode = { 'n', 'v' },
      desc = 'Send Context to AI',
    },
    {
      '<leader>an',
      function()
        require('agentic').new_session()
      end,
      mode = { 'n', 'v' },
      desc = 'New AI Session',
    },
    {
      '<leader>ad',
      function()
        require('agentic').add_current_line_diagnostics()
      end,
      desc = 'Add current line diagnostic to Agentic',
      mode = { 'n' },
    },
    {
      '<leader>aD',
      function()
        require('agentic').add_buffer_diagnostics()
      end,
      desc = 'Add all buffer diagnostics to Agentic',
      mode = { 'n' },
    },
    {
      '<leader>ac',
      function()
        require('agentic').stop_generation()
      end,
      mode = { 'n', 'v' },
      desc = 'AI: Cancel generation',
    },
  },
}
