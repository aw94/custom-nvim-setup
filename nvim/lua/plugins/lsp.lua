return {
  "neovim/nvim-lspconfig",
  dependencies = {
    "williamboman/mason.nvim",
    "williamboman/mason-lspconfig.nvim",
    "hrsh7th/cmp-nvim-lsp",
  },
  config = function()
    -- === Mason Setup ===
    require("mason").setup()

    -- === Mason-LSPConfig Setup ===
    require("mason-lspconfig").setup({
      ensure_installed = { "lua_ls", "ts_ls", "clangd", "jsonls", "omnisharp" },
      automatic_installation = true,
    })

    -- === LSPConfig Setup ===
    local lspconfig = require("lspconfig")
    local capabilities = require("cmp_nvim_lsp").default_capabilities()

    -- Format Keymap
    vim.keymap.set("n", "<leader>df", function()
      vim.lsp.buf.format()
    end, { noremap = true, silent = true })

    -- Setup OmniSharp for C#
    lspconfig.omnisharp.setup({
      cmd = {
        vim.fn.stdpath("data") .. "/mason/bin/omnisharp",
        "--languageserver",
        "--hostPID",
        tostring(vim.fn.getpid()),
      },
      enable_roslyn_analyzers = true,
      organize_imports_on_format = true,
      capabilities = capabilities,
    })

    -- Setup Other LSPs
    for _, lsp in ipairs({ "lua_ls", "ts_ls", "clangd", "jsonls" }) do
      lspconfig[lsp].setup({
        capabilities = capabilities,
      })
    end
  end,
}

