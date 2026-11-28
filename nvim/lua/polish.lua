-- if true then return end -- WARN: REMOVE THIS LINE TO ACTIVATE THIS FILE

-- This will run last in the setup process.
-- This is just pure lua so anything that doesn't
-- fit in the normal config locations above can go here

vim.opt.iskeyword:remove "_"

-- Clipboard over SSH: copy to the local machine's clipboard via OSC 52 escape sequences.
-- Pasting reads Neovim's own registers, because many terminals (e.g. Windows Terminal)
-- don't answer OSC 52 read requests, and Neovim would hang waiting for one.
-- To paste text copied on the local machine, use the terminal's paste (Ctrl+Shift+V / right-click).
if vim.env.SSH_TTY or vim.env.SSH_CONNECTION then
  local osc52 = require "vim.ui.clipboard.osc52"
  local function paste()
    return { vim.split(vim.fn.getreg "", "\n"), vim.fn.getregtype "" }
  end
  vim.g.clipboard = {
    name = "OSC 52",
    copy = { ["+"] = osc52.copy "+", ["*"] = osc52.copy "*" },
    paste = { ["+"] = paste, ["*"] = paste },
  }
  vim.opt.clipboard = "unnamedplus"
end
