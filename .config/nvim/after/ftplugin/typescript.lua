local ol = vim.opt_local

-- Indent: global default is 4, most TS code uses 2
ol.shiftwidth = 2
ol.tabstop = 2
ol.softtabstop = 2

-- Treesitter folds
ol.foldmethod = "expr"
ol.foldexpr = "v:lua.vim.treesitter.foldexpr()"
ol.foldlevel = 99

-- :make type-checks with the project's tsc, else the one Mason ships with ts_ls
local tsc = vim.fs.find("node_modules/.bin/tsc", { upward = true, path = vim.fs.dirname(vim.api.nvim_buf_get_name(0)) })[1]
  or vim.fn.stdpath("data") .. "/mason/packages/typescript-language-server/node_modules/.bin/tsc"
local project = vim.fs.root(0, "tsconfig.json")

vim.cmd.compiler("tsc")
ol.makeprg = vim.fn.shellescape(tsc) .. " --noEmit --pretty false " .. (project and "-p " .. vim.fn.shellescape(project) or "%")

vim.keymap.set("n", "<LocalLeader>o", "<Cmd>LspTypescriptSourceAction<CR>", { buffer = 0, desc = "TS source actions" })
