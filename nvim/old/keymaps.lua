-- lua/keymaps.lua

-- Helper for mapping keys
local map = vim.keymap.set
local opts = { noremap = true, silent = true }

-- Leader key
vim.g.mapleader = " "

-- === General ===
map("n", "<leader>y", '"+y', opts)
map("v", "<leader>y", '"+y', opts)

-- === Diagnostic ===
map("n", "<leader>d", vim.diagnostic.open_float, opts)
map("n", "<leader>da", vim.lsp.buf.code_action, opts)
map("n", "<leader>dn", vim.diagnostic.goto_next, { desc = "Next diagnostic" })
map("n", "<leader>dp", vim.diagnostic.goto_prev, { desc = "Previous diagnostic" })
map("n", "<leader>df", function() vim.lsp.buf.format() end, opts)
map("n", "<leader>dd", vim.diagnostic.open_float, { desc = "Show Diagnostic (Cursor)"})
-- === NvimTree ===
map("n", "<leader>e", ":NvimTreeToggle<CR>", { noremap = true, silent = true, desc = "Toggle File Explorer" })

-- === Telescope ===
map("n", "<leader>ff", "<cmd>Telescope find_files<CR>", { noremap = true, silent = true, desc = "Find Files" })

-- === DAP Debugger ===
map("n", "<F5>", function() require("dap").continue() end, { desc = "DAP Continue" })
map("n", "<F10>", function() require("dap").step_over() end, { desc = "DAP Step Over" })
map("n", "<F11>", function() require("dap").step_into() end, { desc = "DAP Step Into" })
map("n", "<F12>", function() require("dap").step_out() end, { desc = "DAP Step Out" })
map("n", "<leader>b", function() require("dap").toggle_breakpoint() end, { desc = "Toggle Breakpoint" })
map("n", "<leader>du", function() require("dapui").toggle() end, { desc = "Toggle DAP UI" })
map("n", "<leader>dq", function() require("dap").terminate() end, { desc = "Terminate Debug Session" })

-- === DAP REPL (optional custom command) ===
vim.api.nvim_create_user_command("DapRepl", function()
  require("dap").repl.open()
end, {})

