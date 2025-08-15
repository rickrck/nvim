require("nvchad.configs.lspconfig").defaults()

local servers = { "html", "cssls", "pylsp", "pylsp", "dockerls", "rust_analyzer", "ts_ls", "tailwindcss", "eslint" }
vim.lsp.enable(servers)

local lspconfig = require "lspconfig"

local capabilities = require("blink.cmp").get_lsp_capabilities()

for _, lsp in ipairs(servers) do
  lspconfig[lsp].setup {
    capabilities = capabilities,
  }
end

-- read :h vim.lsp.config for changing options of lsp servers 
