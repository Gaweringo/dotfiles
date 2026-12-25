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
        require('agentic').toggle { focus_prompt = false }
      end,
      mode = { 'n', 'v' },
      desc = 'Toggle AI Chat',
    },
    {
      '<leader>af',
      function()
        require('agentic').open()
      end,
      mode = { 'n', 'v' },
      desc = 'Focus AI Chat',
    },
    {
      '<leader>as',
      function()
        require('agentic').add_selection_or_file_to_context { focus_prompt = false }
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
      '<leader>aN',
      function()
        require('agentic').new_session_with_provider()
      end,
      mode = { 'n', 'v' },
      desc = 'New AI Session (with provider)',
    },
    {
      '<leader>ar',
      function()
        require('agentic').restore_session()
      end,
      mode = { 'n', 'v' },
      desc = 'restore session',
    },
    {
      '<leader>aS',
      function()
        require('agentic').select_session()
      end,
      mode = { 'n', 'v' },
      desc = 'Select session',
    },
    {
      '<leader>ad',
      function()
        require('agentic').add_current_line_diagnostics { focus_prompt = false }
      end,
      desc = 'Add current line diagnostic to Agentic',
      mode = { 'n' },
    },
    {
      '<leader>aD',
      function()
        require('agentic').add_buffer_diagnostics { focus_prompt = false }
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
