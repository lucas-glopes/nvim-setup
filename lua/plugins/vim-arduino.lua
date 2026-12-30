---@type LazySpec
return {
  "stevearc/vim-arduino",
  ft = { "arduino", "ino" },
  init = function()
    vim.g.arduino_cmd = "/home/lucas/.local/bin/arduino-cli-quiet"
    vim.g.arduino_use_cli = 1
    vim.g.arduino_dir = "/home/lucas/.arduino15"
  end,
  config = function()
    local function run_in_float(cmd)
      local width = math.floor(vim.o.columns * 0.85)
      local height = math.floor(vim.o.lines * 0.75)
      local row = math.floor((vim.o.lines - height) / 2)
      local col = math.floor((vim.o.columns - width) / 2)

      local buf = vim.api.nvim_create_buf(false, true)
      local win = vim.api.nvim_open_win(buf, true, {
        relative = "editor",
        width = width,
        height = height,
        row = row,
        col = col,
        style = "minimal",
        border = "rounded",
      })

      vim.fn.jobstart(cmd, {
        term = true,
        on_exit = function()
          vim.keymap.set("n", "q", function()
            if vim.api.nvim_win_is_valid(win) then vim.api.nvim_win_close(win, true) end
          end, { buffer = buf, silent = true })
        end,
      })
      vim.cmd "startinsert"
    end

    local function arduino_cli_cmd(subcmd)
      local cli = vim.g.arduino_cmd or "/home/lucas/.local/bin/arduino-cli-quiet"
      local fqbn = vim.g.arduino_board or "arduino:avr:uno"
      local dir = vim.fn.expand "%:p:h"

      if subcmd == "verify" then
        return string.format(
          "%s compile --fqbn %s %s",
          vim.fn.shellescape(cli),
          vim.fn.shellescape(fqbn),
          vim.fn.shellescape(dir)
        )
      elseif subcmd == "upload" then
        local port = vim.g.arduino_port or ""
        local port_flag = port ~= "" and (" -p " .. vim.fn.shellescape(port)) or ""
        return string.format(
          "%s upload --fqbn %s%s %s",
          vim.fn.shellescape(cli),
          vim.fn.shellescape(fqbn),
          port_flag,
          vim.fn.shellescape(dir)
        )
      end
    end

    vim.api.nvim_create_user_command("ArduinoVerifyFloat", function() run_in_float(arduino_cli_cmd "verify") end, {})

    vim.api.nvim_create_user_command("ArduinoUploadFloat", function() run_in_float(arduino_cli_cmd "upload") end, {})
  end,
  keys = {
    { "<leader>aa", "<cmd>ArduinoAttach<cr>", desc = "Arduino: Attach", ft = { "arduino", "ino" } },
    { "<leader>av", "<cmd>ArduinoVerifyFloat<cr>", desc = "Arduino: Verify (float)", ft = { "arduino", "ino" } },
    { "<leader>au", "<cmd>ArduinoUploadFloat<cr>", desc = "Arduino: Upload (float)", ft = { "arduino", "ino" } },
    { "<leader>as", "<cmd>ArduinoSerial<cr>", desc = "Arduino: Serial Monitor", ft = { "arduino", "ino" } },
    { "<leader>aU", "<cmd>ArduinoUploadAndSerial<cr>", desc = "Arduino: Upload + Serial", ft = { "arduino", "ino" } },
    { "<leader>ab", "<cmd>ArduinoChooseBoard<cr>", desc = "Arduino: Escolher placa", ft = { "arduino", "ino" } },
    { "<leader>ap", "<cmd>ArduinoChoosePort<cr>", desc = "Arduino: Escolher porta", ft = { "arduino", "ino" } },
  },
}
