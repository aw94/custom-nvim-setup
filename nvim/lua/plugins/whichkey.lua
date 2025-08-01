return {
  "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {}, -- use default config or extend if needed
    keys = {
        -- Diagnostic group
        { "<leader>d", desc = "+Diagnostics" },
        { "<leader>da", vim.lsp.buf.code_action, desc = "Code Action" },
        { "<leader>df", function() vim.lsp.buf.format() end, desc = "Format Code" },
        { "<leader>dn", vim.diagnostic.goto_next, desc = "Next Diagnostic" },
        { "<leader>dp", vim.diagnostic.goto_prev, desc = "Previous Diagnostic" },
        { "<leader>dq", function() require("dap").terminate() end, desc = "Terminate Debug Session" },
        { "<leader>du", function() require("dapui").toggle() end, desc = "Toggle DAP UI" },
        { "<leader>dd", vim.diagnostic.open_float, desc = "Show Diagnostic (Cursor)" },
 
        -- Breakpoints
        { "<leader>b", function() require("dap").toggle_breakpoint() end, desc = "Toggle Breakpoint" },

        -- Yank
        { "<leader>y", '"+y', mode = { "n", "v" }, desc = "Yank to Clipboard" },

        -- NvimTree
        { "<leader>e", ":NvimTreeToggle<CR>", desc = "Toggle NvimTree" },

        -- Telescope
        { "<leader>ff", "<cmd>Telescope find_files<CR>", desc = "Find Files" },

        -- F-keys for DAP
        { "<F5>", function() require("dap").continue() end, desc = "DAP Continue" },
        { "<F10>", function() require("dap").step_over() end, desc = "DAP Step Over" },
        { "<F11>", function() require("dap").step_into() end, desc = "DAP Step Into" },
        { "<F12>", function() require("dap").step_out() end, desc = "DAP Step Out" },
        
        -- Nvim general
        { "<Esc>", [[<C-\><C-n>]], mode = {"t"}, { "Exit Terminal Mode" } },
        -- Optional: show local keymaps
        {
          "<leader>?",
          function()
            require("which-key").show({ mode = "n", global = false })
            end,
          desc = "Show Buffer-Local Keymaps",
        },
      },

}

