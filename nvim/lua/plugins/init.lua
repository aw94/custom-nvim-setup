-- lua/plugins/init.lua

-- Bootstrap lazy.nvim if not installed
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

-- Setup plugins with lazy.nvim
require("lazy").setup({

  -- Theme 🎨
  {
    "folke/tokyonight.nvim",
    lazy = false,
    priority = 1000,
  },

  -- Which-Key 🚀
  {
  import = "plugins.whichkey"
  },

  -- NvimTree 🌲
  { import = "plugins.nvimtree" },

  -- Telescope 🔭
  { import = "plugins.telescope" },

  -- Treesitter 🌈
  { import = "plugins.treesitter" },

  -- LSP 🧠
  { import = "plugins.lsp" },

  -- Completion 🔮
  { import = "plugins.cmp" },

  -- DAP (Debug Adapter Protocol) 🐞
  { import = "plugins.dap" },

  -- Statusline
  {
    "nvim-lualine/lualine.nvim",
    config = function()
      require("lualine").setup()
    end,
  },

  -- Git integration
  {
    "lewis6991/gitsigns.nvim",
    config = function()
      require("gitsigns").setup()
    end,
  },

  -- Autopairs
  {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    config = function()
      require("nvim-autopairs").setup()
    end,
  },

  -- Required dependency for DAP UI
  { "nvim-neotest/nvim-nio" },

  -- Icons (used by nvim-tree, telescope, lualine, etc.)
  { "nvim-tree/nvim-web-devicons" },

  -- Netcoredbg wrapper
  {
    "Cliffback/netcoredbg-macOS-arm64.nvim",
    dependencies = { "mfussenegger/nvim-dap" },
    config = function()
      require("netcoredbg-macOS-arm64").setup(require("dap"))
    end,
  },
})
vim.cmd.colorscheme("tokyonight-night")

