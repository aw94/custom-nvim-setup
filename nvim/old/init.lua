local function on_attach(bufnr)
  local api = require("nvim-tree.api")
  -- load default mappings
  api.config.mappings.default_on_attach(bufnr)

  -- add custom mapping: Shift+C to cd
  local opts = { desc = "nvim-tree: cd", buffer = bufnr, noremap = true, silent = true, nowait = true }
  vim.keymap.set("n", "C", api.tree.change_root_to_node, opts)
end
vim.opt.swapfile = true
vim.opt.shortmess:remove("A")

vim.g.mapleader = " " -- Set space as leader key
vim.keymap.set("n", "<leader>d", vim.diagnostic.open_float, { noremap = true, silent = true })
vim.keymap.set("n", "<leader>da", vim.lsp.buf.code_action, { noremap = true, silent = true })
vim.keymap.set("n", "<leader>dn", vim.diagnostic.goto_next, { desc = "Next diagnostic" })
vim.keymap.set("n", "<leader>dp", vim.diagnostic.goto_prev, { desc = "Previous diagnostic" })
vim.keymap.set("n", "<leader>y", '"+y', { noremap = true, silent = true })
vim.keymap.set("v", "<leader>y", '"+y', { noremap = true, silent = true })
vim.keymap.set("n", "<F5>", function()
  require("dap").continue()
end)
vim.keymap.set("n", "<F10>", function()
  require("dap").step_over()
end)
vim.keymap.set("n", "<F11>", function()
  require("dap").step_into()
end)
vim.keymap.set("n", "<F12>", function()
  require("dap").step_out()
end)
vim.keymap.set("n", "<Leader>b", function()
  require("dap").toggle_breakpoint()
end)
vim.keymap.set("n", "<Leader>du", function()
  require("dapui").toggle()
end)
vim.keymap.set("n", "<Leader>dq", function()
  require("dap").terminate()
end, { desc = "Terminate Debug Session" })

-- Plugin manager: Lazy
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git", "clone", "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    lazypath
  })
end
vim.opt.rtp:prepend(lazypath)

-- Load Plugins
require("lazy").setup({
  {
    "Cliffback/netcoredbg-macOS-arm64.nvim",
    dependencies = { "mfussenegger/nvim-dap" }
  },
{
  "windwp/nvim-autopairs",
  event = "InsertEnter",
  config = function()
    require("nvim-autopairs").setup()
  end,
},
{
  "folke/which-key.nvim",
  event = "VeryLazy",
   init = function()
    vim.o.timeout = true
    vim.o.timeoutlen = 300
  end,
  config = function()
    require("which-key").setup({
      -- Optional: customize here
    })
  end,
},
  -- 🌃 TokyoNight Theme
  {
    "folke/tokyonight.nvim",
    lazy = false,
    priority = 1000,
  },
  {
  "nvim-neotest/nvim-nio",
},

{
  "mfussenegger/nvim-dap",
},
{
  "rcarriga/nvim-dap-ui",
  dependencies = { "nvim-dap" },
  config = function()
    local dap, dapui = require("dap"), require("dapui")
    dapui.setup()
    dap.listeners.after.event_initialized["dapui_config"] = function()
      dapui.open()
    end
    dap.listeners.before.event_terminated["dapui_config"] = function()
      dapui.close()
    end
    dap.listeners.before.event_exited["dapui_config"] = function()
      dapui.close()
    end
  end
},


  -- Telescope 🔭
  {
    "nvim-telescope/telescope.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
  },

  -- 🌲 NvimTree File Explorer
  {
    "nvim-tree/nvim-tree.lua",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      require("nvim-tree").setup({
      on_attach = on_attach,
        view = {
          number = true,
          relativenumber = true        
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

      -- Set keymap to toggle nvim-tree
      vim.keymap.set("n", "<leader>e", ":NvimTreeToggle<CR>", { noremap = true, silent = true })
      vim.keymap.set("n", "<leader>e", ":NvimTreeToggle<CR>", { noremap = true, silent = true })
    end,
  },

  -- Treesitter 🌈
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
  },

  -- LSP + C# with Omnisharp 🧠
  "neovim/nvim-lspconfig",
  {
    "williamboman/mason.nvim",
    build = ":MasonUpdate",
  },
  "williamboman/mason-lspconfig.nvim",

  -- Completion 🔮
 "hrsh7th/cmp-nvim-lsp",     -- LSP completions
    "hrsh7th/cmp-buffer",       -- buffer words
    "hrsh7th/cmp-path",         -- filesystem paths
    "hrsh7th/cmp-cmdline",      -- command line
	  "hrsh7th/nvim-cmp",
    "L3MON4D3/LuaSnip",         -- snippet engine
    "saadparwaiz1/cmp_luasnip", -- LuaSnip completion

  -- Statusline
  "nvim-lualine/lualine.nvim",

  -- Icons
  "nvim-tree/nvim-web-devicons",

  -- Git
  "lewis6991/gitsigns.nvim",
})
require("luasnip.loaders.from_lua").lazy_load({ paths = "~/.config/nvim/lua/snippets" })
require('netcoredbg-macOS-arm64').setup(require('dap'))

-- === Telescope ===
require("telescope").setup()
vim.keymap.set("n", "<leader>ff", "<cmd>Telescope find_files<CR>", { noremap = true, silent = true, desc="Find Files" })

-- == Which-Key ===
local wk = require("which-key")
wk.add(
  {
    { "<leader>b", desc = "Toggle Breakpoint" },
    { "<leader>d", group = "Diagnostics" },
    { "<leader>da", desc = "Code Action" },
    { "<leader>df", desc = "Format Code" },
    { "<leader>dn", "Next Diagnostic" },
    { "<leader>dp", "Previous Diagnostic" },
    { "<leader>dq", desc = "Terminate Debug Session" },
    { "<leader>du", desc = "Toggle DAP UI" },
    { "<leader>e", desc = "Toggle NvimTree" },
    { "<leader>ff", desc = "Telescope Find Files" },
    { "<leader>y", desc = "Yank to clipboard" },
    { "<F5>", desc = "DAP Continue" },
    { "<F10>", desc = "DAP Step Over" },
    { "<F11>", desc = "DAP Step Into" },
    { "<F12>", desc = "DAP Step Out" },
  }

--    { "<leader>b", function() require("dap").toggle_breakpoint() end, desc = "Toggle Breakpoint" },
--    { "<leader>d", group = "Diagnostics" },
--    { "<leader>da", vim.lsp.buf.code_action, desc = "Code Action" },
--    { "<leader>df", function() vim.lsp.buf.format() end, desc = "Format Code" },
--    { "<leader>dn", vim.diagnostic.goto_next, desc = "Next Diagnostic" },
--    { "<leader>dp", vim.diagnostic.goto_prev, desc = "Previous Diagnostic" },
--    { "<leader>dq", function() require("dap").terminate() end, desc = "Terminate Debug Session" },
--    { "<leader>du", function() require("dapui").toggle() end, desc = "Toggle DAP UI" },
--    { "<leader>e", "<cmd>NvimTreeToggle<CR>", desc = "Toggle NvimTree" },
--    { "<leader>ff", desc = "<cmd>NvimTreeToggle<CR>" },
--    { "<leader>y", '"+y', desc = "Yank to clipboard" },
)



vim.cmd.colorscheme("tokyonight-night")

-- === General Options ===
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.mouse = "a"
vim.opt.termguicolors = true
vim.opt.clipboard = "unnamedplus"
vim.opt.expandtab = true
vim.opt.shiftwidth = 2
vim.opt.tabstop = 2

-- === Treesitter ===
require("nvim-treesitter.configs").setup({
  ensure_installed = { "lua", "json", "html", "javascript", "typescript", "c", "cpp", "c_sharp" },
  highlight = { enable = true },
  indent = { enable = true },
})

-- === Mason + LSP Setup ===
require("mason").setup()
require("mason-lspconfig").setup({
  ensure_installed = { "lua_ls", "ts_ls", "clangd", "jsonls", "omnisharp" },
  automatic_installation = true,
})

local lspconfig = require("lspconfig")
local capabilities = require("cmp_nvim_lsp").default_capabilities()
vim.keymap.set("n", "<leader>df", function()
  vim.lsp.buf.format()
end, { noremap = true, silent = true })

-- Setup OmniSharp for C# with analyzers
lspconfig.omnisharp.setup({
cmd = { vim.fn.stdpath("data") .. "/mason/bin/omnisharp", "--languageserver", "--hostPID", tostring(vim.fn.getpid()) },
  enable_roslyn_analyzers = true,
  organize_imports_on_format = true,
  capabilities = capabilities,
})

-- Setup other LSPs
for _, lsp in ipairs({ "lua_ls", "ts_ls", "clangd", "jsonls" }) do
  lspconfig[lsp].setup({
    capabilities = capabilities,
  })
end

-- === Completion ===
local cmp = require("cmp")
cmp.setup({
  snippet = {
    expand = function(args)
      require("luasnip").lsp_expand(args.body)
    end,
  },
  mapping = cmp.mapping.preset.insert({
    ["<Tab>"] = cmp.mapping.select_next_item(),
    ["<S-Tab>"] = cmp.mapping.select_prev_item(),
    ["<CR>"] = cmp.mapping.confirm({ select = true }),
  }),
  sources = {
    { name = "nvim_lsp" },
    { name = "luasnip" },
  },
})

-- === Lualine ===
require("lualine").setup()

-- === Gitsigns ===
require("gitsigns").setup()
print(vim.inspect(vim.opt.rtp))

require("nuget").setup()

-- === DAP Setup ===
local dap = require("dap")
require("dap").set_log_level("TRACE")  -- Options: "ERROR", "WARN", "INFO", "DEBUG", "TRACE"

dap.adapters.coreclr = {
  type = "executable",
  command = vim.fn.expand("/usr/local/bin/netcoredbg/netcoredbg"), 
  args = { "--interpreter=vscode" },
}

dap.configurations.cs = {
  {
    type = "coreclr",
    name = "launch - netcoredbg",
    request = "launch",
    program = function() 
    vim.cmd("write")
 local code = os.execute("dotnet build")
      if code ~= 0 then
        vim.notify("Build failed", vim.log.levels.ERROR)
        return
      end
      return vim.fn.input('Path to binary: ', vim.fn.getcwd() .. '/bin/Debug/', 'file')
    end,
  },
  {
    type = "coreclr",
    name = "attach - netcoredbg",
    request = "attach",
    processId = require('dap.utils').pick_process,
  },
}
vim.api.nvim_create_user_command("DapRepl", function()
  require("dap").repl.open()
end, {})

