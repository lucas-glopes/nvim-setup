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

  -- system clipboard
  vim.opt.clipboard = "unnamedplus"

  -- paste shortcuts
  vim.keymap.set("n", "<C-S-v>", '"+p', { desc = "Paste from system clipboard" })
  vim.keymap.set({ "i", "c" }, "<C-S-v>", "<C-r>+", { desc = "Paste from system clipboard" })
  vim.keymap.set("c", "<C-v>", "<C-r>+", { desc = "Paste in cmdline" })
  vim.keymap.set("t", "<C-S-v>", [[<C-\><C-n>"+pi]], { desc = "Paste from system clipboard in terminal" })
end
