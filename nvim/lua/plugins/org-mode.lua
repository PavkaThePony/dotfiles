return {
  'nvim-orgmode/orgmode',
  config = function()
    require('orgmode').setup({
      org_agenda_files = '~/orgfiles/**/*',
      org_default_notes_file = '~/orgfiles/light.org',
    })

    vim.lsp.enable('org')
  end,
  lazy = false,
}
