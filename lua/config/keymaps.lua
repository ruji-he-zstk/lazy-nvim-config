-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

local opts = { noremap = true, silent = true }
local map = vim.keymap.set
local unmap = vim.keymap.del

-- cut and delete
for _, lhs in ipairs({ "c", "C", "d", "D", "x", "X" }) do
  map({ "n", "x" }, lhs, '"_' .. lhs, opts)
end

map({ "n", "x" }, "m", "d", opts)
map({ "n", "x" }, "M", "D", opts)
map("n", "mm", "dd", opts)

map({ "n", "x" }, "<leader>m", "m", opts)

-- copy path of current buffer
map("n", "<leader>bc", function()
  local project_marker = { ".git" }
  local project_root = vim.fs.root(0, project_marker) or vim.fn.getcwd()
  local full_path = vim.fn.glob("%:p")
  local file_path = string.gsub(full_path, project_root, "")
  if string.sub(file_path, 1, 1) == "/" then
    file_path = string.sub(file_path, 2)
  end
  vim.fn.setreg("+", file_path)
  vim.print("Filepath copied to clipboard!")
end, vim.fn.extend(opts, { desc = "copy path" }))

-- horizontal scroll
map({ "n", "x", "i" }, "<M-ScrollWheelUp>", "<ScrollWheelLeft>")
map({ "n", "x", "i" }, "<M-ScrollWheelDown>", "<ScrollWheelRight>")

-- remap M-j and M-k to M-J and M-K
local modes = { "n", "i", "v" }
for _, mode in ipairs(modes) do
  for _, keymap in ipairs(vim.api.nvim_get_keymap(mode)) do
    if keymap.lhs == "<M-j>" then
      map(mode, "<M-J>", keymap.rhs, vim.fn.extend(opts, { desc = keymap.desc }))
    elseif keymap.lhs == "<M-k>" then
      map(mode, "<M-K>", keymap.rhs, vim.fn.extend(opts, { desc = keymap.desc }))
    end
  end
end

unmap(modes, "<M-j>")
unmap(modes, "<M-k>")
