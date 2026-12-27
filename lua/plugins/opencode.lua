return {
  "NickvanDyke/opencode.nvim",
  dependencies = {
    { "folke/snacks.nvim", optional = true },
  },
  config = function()
    vim.o.autoread = true

    vim.keymap.set(
      { "n", "x" },
      "<leader>Oa",
      function() require("opencode").ask "@this: " end,
      { desc = "Opencode ask" }
    )

    vim.keymap.set(
      { "n", "x" },
      "<leader>Os",
      function() require("opencode").select() end,
      { desc = "Opencode select" }
    )

    local Terminal = require("toggleterm.terminal").Terminal
    local opencode_term = Terminal:new {
      cmd = "opencode",
      direction = "float",
      hidden = true,
      float_opts = {
        border = "curved",
      },
      on_open = function(term)
        vim.cmd "startinsert!"
        vim.keymap.set(
          "t",
          "<leader>Ot",
          function() term:toggle() end,
          { buffer = term.bufnr, noremap = true, silent = true, desc = "Toggle Opencode terminal" }
        )
      end,
    }

    vim.keymap.set(
      { "n", "t" },
      "<leader>Ot",
      function() opencode_term:toggle() end,
      { desc = "Toggle Opencode terminal" }
    )
  end,
}
