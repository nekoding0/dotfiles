vim.g.mapleader = " "

-- local variabel
local keymap = vim.keymap.set

keymap("n", "<leader>w", ":w<CR>")
keymap("n", "<leader>q", ":q<CR>")
keymap("n", "<c-_>", "gcc", { remap = true })
keymap("v", "<c-_>", "gcc", { remap = true })
keymap("n", "<leader>nh", ":nohl<CR>")

-- JK Escape
keymap("i", "jk", function ()
  return vim.fn.pumvisible() == 1 and "<C-e>" or "<Esc>"
end, { expr = true, noremap = true, silent = true }
)

-- visual mode
keymap("v", "jk", "<Esc>", { noremap = true, silent = true })

-- visual block mode
keymap("x", "jk", "<Esc>", { noremap = true, silent = true })

-- select mode
keymap("s", "jk", "<Esc>", { noremap = true, silent = true })

-- delay logic
local last_j_time = 0

keymap("i", "j", function()
  last_j_time = vim.loop.now()
  return "j"
end, { expr = true })

keymap("i", "k", function()
if vim.loop.now() - last_j_time < 300 then
  return "<Esc>"
end
return "k"
end, { expr = true })

-- LSP
keymap("n", "K", vim.lsp.buf.hover)
keymap("n", "gd", vim.lsp.buf.definition)
keymap("n", "<leader>rn", vim.lsp.buf.rename)
keymap("n", "<leader>D", "<cmd>Telescope diagnostics bufnr=0<CR>")

-- Neotree
keymap("n", "<leader>e", ":Neotree toggle<CR>", { silent = true })
keymap("n", "<leader>o", ":Neotree focus<CR>", { silent = true })
keymap("n", "<leader>g", ":Neotree git_status<CR>", { silent = true })
keymap("n", "<leader>w", "<C-w>w", { silent = true })

-- Navigasi antar tab
keymap("n", "<leader>tn", "<cmd>tabn<CR>", { silent = true })
keymap("n", "<leader>tp", "<cmd>tabp<CR>", { silent = true })


