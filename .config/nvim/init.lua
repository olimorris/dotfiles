_G.om = {}
om.home = os.getenv("HOME")
om.nvim_start_time = vim.uv.hrtime()
om.ssh = vim.env.NVIM_APPNAME == "nvim-remote" -- On a server, via `:connect ssh://`. Neovim reserves this name
om.on_personal = vim.uv.os_gethostname() == "Oli's MacBook Pro"
om.on_big_screen = function()
  return vim.o.columns > 150 and vim.o.lines >= 40
end

-- CodeCompanion uses worktrees
local function codecompanion_rtp()
  local dir = "/Code/Neovim/codecompanion.nvim/"
  local worktree = vim.fn.getenv("CODECOMPANION_WORKTREE")

  if worktree == vim.NIL or worktree == "main" then
    return string.format("%s%s%s", om.home, dir, "main")
  end

  vim.schedule(function()
    vim.notify(string.format("Using `%s` worktree", worktree), vim.log.levels.INFO, { title = "CodeCompanion" })
  end)

  return om.home .. dir .. worktree
end

-- Local plugins. A server doesn't have these, so it installs them from GitHub
if not om.ssh then
  vim.cmd(string.format("set rtp+=%s", om.home .. "/Code/Neovim/agentsdk_demos/chat"))
  vim.cmd(string.format("set rtp+=%s", om.home .. "/Code/Neovim/agentsdk_demos/explainer"))
  vim.cmd(string.format("set rtp+=%s", om.home .. "/Code/Neovim/agentsdk_demos/spelling"))
  vim.cmd(string.format("set rtp+=%s", om.home .. "/Code/Neovim/agentsdk_demos/summarizer"))
  vim.cmd(string.format("set rtp+=%s", om.home .. "/Code/Neovim/agentsdk.nvim"))

  vim.cmd(string.format("set rtp+=%s", om.home .. "/Code/Neovim/persisted.nvim"))
  vim.cmd(string.format("set rtp+=%s", om.home .. "/Code/Neovim/onedarkpro.nvim"))
  vim.cmd(string.format("set rtp+=%s", om.home .. "/Code/Neovim/onedarkpro.nvim/after")) -- Needed for TS queries

  vim.cmd(string.format("set rtp+=%s", codecompanion_rtp()))
end

om.plugins = {
  -- Dependencies
  "https://github.com/nvim-lua/plenary.nvim",
  "https://github.com/nvim-tree/nvim-web-devicons",

  -- UI and Statusline
  "https://github.com/tpope/vim-sleuth",
  "https://github.com/folke/snacks.nvim",
  "https://github.com/j-hui/fidget.nvim",
  "https://github.com/lewis6991/gitsigns.nvim",
  "https://github.com/nvim-mini/mini.statusline",
  "https://github.com/nvim-mini/mini.statuscolumn",
  "https://github.com/MeanderingProgrammer/render-markdown.nvim",

  -- LSP
  "https://github.com/mason-org/mason.nvim",
  "https://github.com/stevearc/conform.nvim",

  -- Editor
  "https://github.com/stevearc/oil.nvim",
  "https://github.com/nvim-mini/mini.test",
  "https://github.com/stevearc/aerial.nvim",
  "https://github.com/stevearc/overseer.nvim",
  "https://github.com/kylechui/nvim-surround",

  -- Completion
  { src = "https://github.com/saghen/blink.cmp", version = vim.version.range("1.*") },

  -- Tree-sitter
  "https://github.com/windwp/nvim-autopairs",
  "https://github.com/nvim-treesitter/nvim-treesitter",
  { src = "https://github.com/nvim-treesitter/nvim-treesitter-textobjects", version = "main" },
}

if om.ssh then
  -- `:connect` can skip the server's shell config, so CLIs like `claude` aren't on the PATH
  vim.env.PATH = om.home .. "/.local/bin:" .. vim.env.PATH

  vim.list_extend(om.plugins, {
    "https://github.com/olimorris/codecompanion.nvim",
    "https://github.com/olimorris/onedarkpro.nvim",
    "https://github.com/olimorris/persisted.nvim",
  })
end

vim.pack.add(om.plugins, { confirm = not om.ssh })

require("config")
require("keymaps")
require("autocmds")
require("commands")
require("functions")
