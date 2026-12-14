return {
  "nvim-tree/nvim-tree.lua",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  config = function()
    vim.g.loaded_netrw = 1
    vim.g.loaded_netrwPlugin = 1

    require("nvim-tree").setup({
      view = {
        width = 30,
      },
      git = {
        enable = false, 
      },
      filesystem_watchers = {
        enable = true,
        ignore_dirs = {
          "node_modules",
          ".git",
          "AppData",
        },
      },
      filters = {
        dotfiles = true,
        custom = {
          "^AppData$",
          "^NTUSER.*",
          "^ntuser.*",
          "^OneDrive$",
          "^scoop$",
        },
      },
    })

    -- Toggle file explorer with Leader + e (Space + e)
    vim.keymap.set("n", "<c-n>", "<cmd>NvimTreeToggle<CR>", { desc = "Toggle File Explorer" })
  end,
}

