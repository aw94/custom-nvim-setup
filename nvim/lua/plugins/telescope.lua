return {
  "nvim-telescope/telescope.nvim",
  dependencies = { "nvim-lua/plenary.nvim" },
  config = function()
    require("telescope").setup()

    vim.keymap.set("n", "<leader>ff", "<cmd>Telescope find_files<CR>", {
      noremap = true,
      silent = true,
      desc = "Find Files",
    })
  end,
}
