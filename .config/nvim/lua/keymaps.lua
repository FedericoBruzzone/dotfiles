local keymap = vim.keymap.set


vim.g.mapleader = " "
keymap("n", "<space>", "<Nop>")


keymap("t", "<Esc>", "<C-\\><C-N>", { desc = "Exit terminal mode" })
keymap("n", "<leader>cd", '<cmd>lua vim.fn.chdir(vim.fn.expand("%:p:h"))<CR>', { desc = "Cd to current file's dir" })
keymap({ "n", "v" }, "<M-Down>", ":m '>+1<CR>gv=gv", { silent = true, desc = "Move line down" })
keymap({ "n", "v" }, "<M-Up>", ":m '<-2<CR>gv=gv", { silent = true, desc = "Move line up" })
keymap("n", "<leader>s", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]], { desc = "Replace word under cursor" })
keymap("n", "<ESC>u", ":nohlsearch<CR>", { silent = true, desc = "Clear search highlight" })

-- Resize with arrows
keymap("n", "<S-Up>", ":resize +2<CR>", { silent = true, desc = "Increase window height" })
keymap("n", "<S-Down>", ":resize -2<CR>", { silent = true, desc = "Decrease window height" })
keymap("n", "<S-Left>", ":vertical resize -2<CR>", { silent = true, desc = "Decrease window width" })
keymap("n", "<S-Right>", ":vertical resize +2<CR>", { silent = true, desc = "Increase window width" })

-- Clipboard
keymap("x", "<leader>p", [["_dP]], { desc = "Paste without yanking" })
keymap("v", "p", [["_dP]], { silent = true, desc = "Paste without yanking" })
keymap({ "n", "v" }, "<leader>d", [["_d]], { desc = "Delete to black hole" })
keymap({ "n", "v" }, "<leader>y", [["+y]], { desc = "Yank to clipboard" })

function insertFullPath()
  local filepath = vim.fn.expand('%')
  vim.fn.setreg('+', filepath) -- write to clippoard
end
vim.keymap.set('n', '<leader>pc', insertFullPath, { noremap = true, silent = true, desc = "Copy file path to clipboard" })


-- keymap("n", "<Leader>ex", "<cmd>Ex %:p:h<CR>", { desc = "Netrw in current file's dir" })
-- -- Keybind to switch between background dark and light
-- local function toggle_background()
--     if vim.o.background == "dark" then
--         vim.o.background = "light"
--     else
--         vim.o.background = "dark"
--     end
-- end
-- keymap("n", "<leader>cb", toggle_background, { desc = "Toggle dark/light background" })

-- keymap("n", "j", function()
--     return tonumber(vim.api.nvim_get_vvar("count")) > 0 and "j" or "gj"
-- end, { expr = true, silent = true }) -- Move down, but use 'gj' if no count is given
-- keymap("n", "k", function()
--     return tonumber(vim.api.nvim_get_vvar("count")) > 0 and "k" or "gk"
-- end, { expr = true, silent = true }) -- Move up, but use 'gk' if no count is given
