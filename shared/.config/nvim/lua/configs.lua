vim.g.mapleader = " "
vim.g.maplocalleader = " "

local opt = vim.opt

opt.signcolumn = "yes:1"
opt.numberwidth = 2
opt.termguicolors = true
opt.ignorecase = true
opt.swapfile = false
opt.backup = false
opt.autoindent = true
opt.smartindent = true
opt.expandtab = true
opt.tabstop = 2
opt.softtabstop = 2
opt.shiftwidth = 2
opt.shiftround = true -- round to multiple of 'shiftwidth
opt.list = true -- Show whitespace characters
opt.listchars = { tab = "» ", trail = "·", nbsp = "␣" }
opt.number = true
opt.relativenumber = true
opt.wrap = false
opt.cursorline = true
opt.scrolloff = 10
opt.sidescrolloff = 10
opt.inccommand = "split"
opt.undodir = os.getenv("HOME") .. "/.vim/undodir"
opt.undofile = true
opt.completeopt = { "menuone", "popup", "noinsert" }
opt.winborder = "rounded"
opt.hlsearch = false
opt.incsearch = true
opt.showmode = false

local map = vim.keymap.set

-- Move between splits using vim motions
map("n", "<C-j>", "<C-w><C-j>")
map("n", "<C-k>", "<C-w><C-k>")
map("n", "<C-l>", "<C-w><C-l>")
map("n", "<C-h>", "<C-w><C-h>")

-- center cursor after jump and search
map("n", "<C-d>", "<C-d>zz")
map("n", "<C-u>", "<C-u>zz")
map("n", "n", "nzzzv")
map("n", "N", "Nzzzv")

-- cd into current file dir
map("n", "<leader>cd", '<cmd>lua vim.fn.chdir(vim.fn.expand("%:p:h"))<CR>')

-- Move highlighted text
map("v", "J", ":m '>+1<CR>gv=gv")
map("v", "K", ":m '<-2<CR>gv=gv")

-- Sets cursor in the middle when half-page jumping and in search terms
-- map('n', '<C-d>', '<C-d>zz')
-- map('n', '<C-u>', '<C-u>zz')
-- map('n', 'n', 'nzzzv')
-- map('n', 'N', 'Nzzzv')

-- yank to system clipboard
map({ "n", "v" }, "<leader>y", [["+y]], { desc = "yank to system clipboard" })
map("n", "<leader>Y", [["+Y]], { desc = "yank to system clipboard" })

-- Replace current word in all file
map("n", "<leader>ss", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]])
-- Creates executable file
map("n", "<leader>xc", "<cmd>!chmod +x %<CR>", { silent = true })
-- Create new tmux session using script to fuzzy find directory
map("n", "<C-f>", "<cmd>silent !tmux neww tmux-sessionizer.sh<CR>")
map("n", "<Esc>", "<cmd>nohlsearch<CR>")
map("n", "<leader>ps", "<cmd>lua vim.pack.update()<CR>")
-- native multicursor (0.13)
local mc_ns = vim.api.nvim_create_namespace("nvim.multicursor")

local function has_cursors() return #vim.api.nvim_buf_get_extmarks(0, mc_ns, 0, -1, { limit = 1 }) > 0 end

-- leave a cursor here, then move only the primary cursor; a count in `normal!` misplaces cursors
local function add_then(keys)
  return function()
    vim.cmd("normal! 2q=")
    local row, col = unpack(vim.api.nvim_win_get_cursor(0))
    vim.api.nvim_buf_set_extmark(0, mc_ns, row - 1, col, {})
    vim.cmd("normal! " .. keys)
  end
end

local function add_match(dir)
  local step = add_then(dir)
  return function()
    if not has_cursors() then vim.fn.setreg("/", [[\<]] .. vim.fn.expand("<cword>") .. [[\>]]) end
    step()
  end
end

map("n", "<M-j>", add_then("j"), { desc = "Add cursor, move down" })
map("n", "<M-k>", add_then("k"), { desc = "Add cursor, move up" })
map("n", "<M-l>", add_match("n"), { desc = "Add cursor, next match" })
map("n", "<M-h>", add_match("N"), { desc = "Add cursor, prev match" })
map("n", "<Esc>", function()
  vim.api.nvim_buf_clear_namespace(0, mc_ns, 0, -1)
  vim.cmd.nohlsearch()
end, { desc = "Clear cursors and search highlight" })

-- control size of splits (width/height)
map("n", "<M-,>", "<c-w>5<", { desc = "decrease left panel width" })
map("n", "<M-.>", "<c-w>5>", { desc = "increase left panel width" })
map("n", "<M-t>", "<C-W>+", { desc = "increase top panel width" })
map("n", "<M-s>", "<C-W>-", { desc = "decrease top panel width" })

local autocmd = vim.api.nvim_create_autocmd
local augroup = vim.api.nvim_create_augroup
autocmd("TextYankPost", {
  group = augroup("highlight-yank", { clear = true }),
  callback = function() vim.hl.on_yank() end,
})
