-- This file contains general keymaps not tied to a specific plugin.

local keymap = vim.keymap

-- Change ESC in insert mode to JJ since it is faster.
keymap.set("i", "jj", "<ESC>")
keymap.set("n", "n", "nzzzv", { desc = "Next search (centered)" })
keymap.set("n", "N", "Nzzzv", { desc = "Previous search (centered)" })
keymap.set("n", "<leader>nh", ":nohl<CR>", { desc = 'Clear search highlights'})
keymap.set("n", "<leader>rr", ":RunCode<CR>", { silent = false, desc = "Run Code" })
keymap.set("n", "<leader>cc", ":RunClose<CR>", { silent = false, desc = "Close Code Runner" })
keymap.set("n", "<leader>tw", ":set wrap!<CR>", { desc = "Toggle line wrap" })
keymap.set("x", "<leader>p", '"_dP', { desc = "Paste without yanking" })
keymap.set("v", "J", ":m '>+1<CR>gv=gv", { desc = 'Move Selected Lines Down'})
keymap.set("v", "K", ":m '<-2<CR>gv=gv", { desc = 'Move Selected Lines Up'})
keymap.set("v", "<", "<gv", { desc = "Indent left" })
keymap.set("v", ">", ">gv", { desc = "Indent right" })
keymap.set("i", "<C-s>", "<ESC>:w<CR>", { silent = false, desc = "Save file" })
keymap.set("n", "<C-s>", ":w<CR>", { silent = false, desc = "Save file" })

-- Window navigation
keymap.set("n", "<C-h>", "<C-w>h", { desc = "Go to left window" })
keymap.set("n", "<C-j>", "<C-w>j", { desc = "Go to down window" })
keymap.set("n", "<C-k>", "<C-w>k", { desc = "Go to up window" })
keymap.set("n", "<C-l>", "<C-w>l", { desc = "Go to right window" })

-- Buffer navigation
keymap.set("n", "<S-l>", ":bnext<CR>", { desc = "Next buffer" })
keymap.set("n", "<S-h>", ":bprevious<CR>", { desc = "Previous buffer" })

-- Keep cursor centered during jumps
keymap.set("n", "<C-d>", "<C-d>zz", { desc = "Scroll down (centered)" })
keymap.set("n", "<C-u>", "<C-u>zz", { desc = "Scroll up (centered)" })

