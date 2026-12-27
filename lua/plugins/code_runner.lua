return {
  "CRAG666/code_runner.nvim",
  dependencies = { "nvim-lua/plenary.nvim" },
  cmd = { "RunCode", "RunFile", "RunProject", "RunClose" },
  keys = {
    { "<leader>rr", "<Cmd>RunCode<CR>", desc = "Run code" },
    { "<leader>rf", "<Cmd>RunFile<CR>", desc = "Run file" },
    { "<leader>rp", "<Cmd>RunProject<CR>", desc = "Run project" },
    { "<leader>rc", "<Cmd>RunClose<CR>", desc = "Close code runner" },
  },
  opts = {
    mode = "float",
    float = {
      border = "rounded",
      width = 0.75,
      height = 0.75,
    },
    filetype = {
      python = function()
        local venv_python = vim.fn.getcwd() .. "/.venv/bin/python"
        if vim.fn.executable(venv_python) == 1 then return venv_python .. " -u $fileName" end
        return "python3 -u $fileName"
      end,
    },
  },
  config = function(_, opts)
    require("code_runner").setup(opts)

    local group = vim.api.nvim_create_augroup("UserCodeRunnerInsert", { clear = true })
    vim.api.nvim_create_autocmd("FileType", {
      group = group,
      pattern = "crunner",
      callback = function(args)
        vim.defer_fn(function()
          if vim.api.nvim_buf_is_valid(args.buf) and vim.api.nvim_get_current_buf() == args.buf then
            vim.cmd "startinsert"
          end
        end, 50)
      end,
    })
  end,
}
