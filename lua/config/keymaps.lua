-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

local map = vim.keymap.set

-- Save: Cmd+S (GUI) and Ctrl+S (terminal)
map({ "n", "i", "v" }, "<D-s>", "<Cmd>w<CR><Esc>", { desc = "Save file" })
map({ "n", "i", "v" }, "<C-s>", "<Cmd>w<CR><Esc>", { desc = "Save file" })

-- Reload LazyVim. Avoid Shift: `<leader><space>` is Find Files, and
-- Shift+Space is often sent as Space, which opens that picker.
map("n", "<leader>rl", "<Cmd>Lazy reload LazyVim<CR>", { desc = "Reload LazyVim" })

-- zoxide: same database as shell `z`
map("n", "<leader>z", function()
  Snacks.picker.zoxide()
end, { desc = "Zoxide jump" })

vim.api.nvim_create_user_command("Z", function(opts)
  local query = vim.trim(opts.args or "")
  if query == "" then
    Snacks.picker.zoxide()
    return
  end
  local result = vim.system({ "zoxide", "query", query }, { text = true }):wait()
  if result.code ~= 0 or not result.stdout or vim.trim(result.stdout) == "" then
    vim.notify("zoxide: no match for '" .. query .. "'", vim.log.levels.WARN)
    return
  end
  local dir = vim.trim(result.stdout:match("^[^\n]+") or "")
  if dir == "" or vim.fn.isdirectory(dir) == 0 then
    vim.notify("zoxide: no match for '" .. query .. "'", vim.log.levels.WARN)
    return
  end
  vim.fn.chdir(dir)
  vim.system({ "zoxide", "add", dir })
  Snacks.explorer({ cwd = dir })
end, {
  nargs = "*",
  desc = "Jump to a zoxide directory",
  complete = function(_, arglead)
    local result = vim.system({ "zoxide", "query", "--list", arglead }, { text = true }):wait()
    if result.code ~= 0 then
      return {}
    end
    return vim.split(result.stdout, "\n", { trimempty = true })
  end,
})
