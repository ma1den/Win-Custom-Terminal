vim.cmd("set softtabstop=4")
vim.cmd("set shiftwidth=4")

-- Set Space as the leader key
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Set file types
vim.filetype.add({
    filename = {
        ["docker-compose.yml"] = "yaml.docker-compose",
        ["docker-compose.yaml"] = "yaml.docker-compose",
        ["compose.yml"] = "yaml.docker-compose",
        ["compose.yaml"] = "yaml.docker-compose",
    },
})


local map = vim.keymap.set

-- General mappings
map("n", "<leader>pv", vim.cmd.Ex, { desc = "Open File Explorer (Netrw)" })

-- Window navigation shortcuts (Ctrl + h/j/k/l)
map("n", "<C-h>", "<C-w>h", { desc = "Go to Left Window" })
map("n", "<C-j>", "<C-w>j", { desc = "Go to Lower Window" })
map("n", "<C-k>", "<C-w>k", { desc = "Go to Upper Window" })
map("n", "<C-l>", "<C-w>l", { desc = "Go to Right Window" })

-- Clear search highlight on pressing <Esc>
map("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear Highlight" })

