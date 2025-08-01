return {
  "nvim-treesitter/nvim-treesitter",
  build = ":TSUpdate",
  config = function()
    require("nvim-treesitter.configs").setup({
      ensure_installed = { "lua", "json", "html", "javascript", "typescript", "c", "cpp", "c_sharp" },
      highlight = { enable = true },
      indent = { enable = true },
    })
  end,
}

