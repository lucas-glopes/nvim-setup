---@type LazySpec
return {
  "akinsho/toggleterm.nvim",
  opts = function(_, opts)
    local Terminal = require("toggleterm.terminal").Terminal

    local ag_term = Terminal:new {
      cmd = "agy",
      direction = "float",
      hidden = true,
      float_opts = {
        border = "curved",
      },
      on_open = function(term)
        vim.cmd "startinsert!"
        -- Permite fechar a janela estando dentro do modo terminal
        vim.api.nvim_buf_set_keymap(term.bufnr, "t", "<leader>At", "<cmd>close<CR>", { noremap = true, silent = true })
      end,
    }

    vim.keymap.set("n", "<leader>At", function() ag_term:toggle() end, { desc = "Antigravity: Toggle terminal" })

    return opts
  end,
}
