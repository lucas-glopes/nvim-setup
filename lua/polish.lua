-- if true then return {} end -- WARN: REMOVE THIS LINE TO ACTIVATE THIS FILE

-- This will run last in the setup process.
-- This is just pure lua so anything that doesn't
-- fit in the normal config locations above can go here

if vim.g.neovide then
  -- scale and performance
  vim.opt.linespace = 4
  vim.g.neovide_refresh_rate = 60
  vim.g.neovide_no_idle = false

  -- GUI font and size
  vim.o.guifont = "JetBrainsMono Nerd Font:h9"

  -- Disable cursor trail
  vim.g.neovide_cursor_trail_size = 0
