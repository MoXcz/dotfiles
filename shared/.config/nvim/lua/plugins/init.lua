vim.pack.add({
  -- Themes
  "https://github.com/rebelot/kanagawa.nvim",
  "https://github.com/ficd0/ashen.nvim",
  -- LSP
  "https://github.com/neovim/nvim-lspconfig",
  "https://github.com/mason-org/mason.nvim",
  "https://github.com/mason-org/mason-lspconfig.nvim",
  "https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim",
  -- Tooling
  "https://github.com/folke/snacks.nvim",
  "https://github.com/nvim-tree/nvim-web-devicons",
  {
    src = "https://github.com/saghen/blink.cmp",
    version = vim.version.range("^1"),
  },
  "https://github.com/stevearc/oil.nvim",
  "https://github.com/nvim-treesitter/nvim-treesitter-textobjects",
  "https://github.com/nvim-treesitter/nvim-treesitter",
  "https://github.com/stevearc/conform.nvim",
  "https://github.com/lewis6991/gitsigns.nvim",
  "https://github.com/tpope/vim-fugitive",
  "https://github.com/nvim-lualine/lualine.nvim",
  "https://github.com/christoomey/vim-tmux-navigator",
  "https://github.com/folke/lazydev.nvim",
  "https://github.com/folke/todo-comments.nvim",
  "https://github.com/MunifTanjim/nui.nvim",
  "https://github.com/m4xshen/hardtime.nvim",
  "https://github.com/m4xshen/smartcolumn.nvim",
  "https://github.com/iamcco/markdown-preview.nvim",
  "https://github.com/MeanderingProgrammer/render-markdown.nvim",
  "https://github.com/github/copilot.vim",
  -- {
  --   src = "https://github.com/ryanmab/onoma.nvim",
  --   version = vim.version.range("*")
  -- },
  "https://github.com/MoXcz/solitude.nvim",
})

-- `theme-apps` records the desktop's mode and colorscheme; without those files Neovim asks the terminal for the mode.
local function theme_state(name)
  local path = vim.fn.expand("~/.local/state/theme/" .. name)
  return vim.uv.fs_stat(path) and vim.fn.readfile(path)[1]
end
local mode = theme_state("mode")
if mode then vim.o.background = mode end
-- Prefer the working copy when it is there.
local solitude = vim.fn.expand("~/workspace/github.com/solitude.nvim")
if vim.uv.fs_stat(solitude) then vim.opt.runtimepath:prepend(solitude) end
vim.cmd.colorscheme(theme_state("nvim") or "solitude")
vim.cmd.packadd("nvim.undotree")
-- run cd ~/.local/share/nvim/site/pack/core/opt/markdown-preview.nvim/app && npx --yes yarn install
vim.cmd.packadd("markdown-preview.nvim")

local map = vim.keymap.set

map("n", "<leader>fu", vim.cmd.Undotree, { desc = "Undo history" })

require("hardtime").setup({
  disabled_filetypes = {
    "nvim-undotree",
  },
})

require("smartcolumn").setup({
  colorcolumn = "120",
  disabled_filetypes = {
    "netrw",
    "oil",
    "mason",
    "help",
    "text",
    "markdown",
    "tex",
    "html",
    "snacks_dashboard",
  },
})

require("plugins.lazydev")
require("plugins.mason")
require("plugins.lsp")
require("plugins.snacks")
require("plugins.blink")
require("plugins.oil")
require("plugins.treesitter")
require("plugins.conform")
require("plugins.git")
require("plugins.statusline")
require("plugins.markdown")
--require("plugins.knapp")
-- require("plugins.onoma")
