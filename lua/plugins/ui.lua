return {

    -- Theme
    {
      "folke/tokyonight.nvim",
      lazy = false,
      priority = 1000,
      config = function()
        vim.cmd("colorscheme tokyonight-night")
      end,
    },
  
    -- File Explorer
    {
      "nvim-tree/nvim-tree.lua",
      dependencies = { "nvim-tree/nvim-web-devicons" },
      config = function()
        require("nvim-tree").setup({})
        vim.keymap.set("n", "<C-n>", ":NvimTreeToggle<CR>")
      end,
    },
  
    -- Status line
    {
      "nvim-lualine/lualine.nvim",
      dependencies = { "nvim-tree/nvim-web-devicons" },
      config = function()
        require("lualine").setup({ options = { theme = "tokyonight" } })
      end,
    },
  
    -- Syntax Highlight
    {
      "nvim-treesitter/nvim-treesitter",
      build = ":TSUpdate",
      opts = {
        ensure_installed = {
          "lua","javascript","typescript","tsx","json","html","css"
        },
        highlight = { enable = true },
      },
    },
  
  }
  