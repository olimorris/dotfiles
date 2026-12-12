local icons = {
  [vim.diagnostic.severity.ERROR] = "",
  [vim.diagnostic.severity.WARN] = "",
  [vim.diagnostic.severity.INFO] = "",
  [vim.diagnostic.severity.HINT] = "",
}

require("mason").setup()

vim.lsp.inline_completion.enable()
vim.lsp.enable({
  "copilot",
  "jdtls",
  "jsonls",
  "lua_ls",
  "pyright",
  "ruby_lsp",
  "sourcekit",
  "ts_ls",
})
vim.lsp.inlay_hint.enable()

vim.diagnostic.config({
  severity_sort = true,
  signs = {
    text = icons,
  },
  underline = false,
  update_in_insert = true,
  virtual_text = false,
})

require("conform").setup({
  format_on_save = {
    timeout_ms = 500,
    lsp_fallback = true,
  },
  formatters_by_ft = {
    css = { "prettier" },
    html = { "prettier" },
    javascript = { "prettier" },
    javascriptreact = { "prettier" },
    json = { "prettier" },
    lua = { "stylua" },
    python = { "isort", "black" },
    ruby = { "rubyfmt" },
    swift = { "swiftformat" },
    typescript = { "prettier" },
    typescriptreact = { "prettier" },
  },
})

require("diagnostics").setup({
  enabled = function()
    local ft = vim.bo.filetype
    return ft ~= "lazy" and ft ~= "mason" and ft ~= "codecompanion"
  end,
  severity_format = icons,
})
