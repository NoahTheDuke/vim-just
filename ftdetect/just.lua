-- Neovim filetype plugin
-- Language:    Justfile
-- Maintainer:  Naomi Bogart <noah.bogart@hey.com>
-- URL:         https://github.com/NoahTheDuke/vim-just.git
-- Last Change: 2026 Dec 20

if vim.fn.has("nvim-0.8") == 1 then
  vim.filetype.add({
    -- Neovim adds start/end anchors to the patterns
    pattern = {
      ['[Jj][Uu][Ss][Tt][Ff][Ii][Ll][Ee]'] = 'just',
      ['.*%.[Jj][Uu][Ss][Tt][Ff][Ii][Ll][Ee]'] = 'just',
      ['.*%.[Jj][Uu][Ss][Tt]'] = 'just',
    },
  })
end
