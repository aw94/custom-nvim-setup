-- lua/plugins/nvimtree.lua
return {
  "nvim-tree/nvim-tree.lua",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  config = function()
    local function on_attach(bufnr)
      local api = require("nvim-tree.api")
      api.config.mappings.default_on_attach(bufnr)

      local opts = { desc = "nvim-tree: cd", buffer = bufnr, noremap = true, silent = true, nowait = true }
      vim.keymap.set("n", "C", api.tree.change_root_to_node, opts)
    end

    require("nvim-tree").setup({
      on_attach = on_attach,
      view = {
        number = true,
        relativenumber = true,
      },
      sync_root_with_cwd = true,
      respect_buf_cwd = true,
      update_focused_file = {
        enable = true,
        update_root = true,
      },
      actions = {
        open_file = {
          quit_on_open = true,
        },
      },
    })

    -- Keymap to toggle nvim-tree
    vim.keymap.set("n", "<leader>e", ":NvimTreeToggle<CR>", { noremap = true, silent = true, desc = "Toggle File Explorer" })
  end,
}

