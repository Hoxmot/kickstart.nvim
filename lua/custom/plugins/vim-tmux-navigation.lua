-- vim-tmux-navigator + vim-herdr-navigation
-- https://github.com/christoomey/vim-tmux-navigator
-- https://github.com/paulbkim-dev/vim-herdr-navigation
-- <C-h/j/k/l> moves between nvim splits, and at an edge crosses into the
-- surrounding tmux, herdr TUI or Herdr app pane.

-- vim-herdr-navigation's editor/nvim.lua owns the keys: it moves between splits
-- and hands off to herdr, the Herdr app or tmux (through vim-tmux-navigator's
-- :TmuxNavigate* commands). vim-tmux-navigator stays for those commands, so its
-- own mappings are off. Both live in this one file because the variable has to
-- be set before vim-tmux-navigator loads, and files here load in any order.
vim.g.tmux_navigator_no_mappings = 1

vim.pack.add {
  'https://github.com/christoomey/vim-tmux-navigator',
  'https://github.com/paulbkim-dev/vim-herdr-navigation',
}

-- The repo isn't laid out as an nvim plugin, so nothing loads the editor side
-- on its own.
local herdr_navigation = vim.pack.get({ 'vim-herdr-navigation' }, { info = false })[1].path
dofile(vim.fs.joinpath(herdr_navigation, 'editor', 'nvim.lua'))

-- The one vim-tmux-navigator mapping vim-herdr-navigation has no equivalent for.
vim.keymap.set('n', '<C-\\>', '<Cmd>TmuxNavigatePrevious<CR>', { silent = true, desc = 'Move focus to the previous tmux pane' })

-- Cross-pane navigation also needs the matching bindings in ~/.tmux.conf, in
-- herdr's config.toml, or in the Herdr app's keys.json (the key-actions mod in
-- the dotfiles repo).
