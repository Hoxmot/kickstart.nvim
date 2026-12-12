-- vim-tmux-navigator
-- https://github.com/christoomey/vim-tmux-navigator
-- Pretty cool plugin, which allows me to easily navigate between nvim and tmux

-- Inside the Herdr app (herdr-core sets HC_TERMINAL_ID in its terminals) the
-- plugin can't cross out of nvim, so its mappings are replaced below.
local in_herdr = vim.env.HC_TERMINAL_ID ~= nil and vim.env.HC_TERMINAL_ID ~= ''
if in_herdr then
  vim.g.tmux_navigator_no_mappings = 1
end

vim.pack.add { 'https://github.com/christoomey/vim-tmux-navigator' }

-- Outside the Herdr app no keymaps are needed here: the plugin binds
-- <C-h/j/k/l> and <C-\> itself on load. The old lazy.nvim spec listed them only
-- to trigger lazy-loading, which vim.pack does not do.
--
-- These are the same directions as the window maps in init.lua, just extended
-- across the nvim <-> tmux boundary. This file loads after them, so the
-- plugin's versions win.
--
-- Cross-pane navigation also needs the matching bindings in ~/.tmux.conf.

-- The Herdr app's key-actions mod hands <C-h/j/k/l> to nvim. Move between
-- splits, and at an edge ask the app to focus the neighbouring pane, as
-- vim-tmux-navigator does with tmux.
if in_herdr then
  local function navigate(wincmd, direction)
    local window = vim.api.nvim_get_current_win()
    vim.cmd('wincmd ' .. wincmd)
    if vim.api.nvim_get_current_win() == window then
      vim.system { 'herdr-app', 'do', 'pane.go', '--direction', direction }
    end
  end

  for key, direction in pairs { h = 'left', j = 'down', k = 'up', l = 'right' } do
    vim.keymap.set('n', '<C-' .. key .. '>', function()
      navigate(key, direction)
    end, { desc = 'Move focus ' .. direction .. ' (nvim split or Herdr pane)' })
  end
end
