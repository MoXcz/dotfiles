function _G.get_oil_winbar()
  local bufnr = vim.api.nvim_win_get_buf(vim.g.statusline_winid)
  local dir = require("oil").get_current_dir(bufnr)
  if dir then
    return vim.fn.fnamemodify(dir, ":~")
  else
    -- If there is no current directory (e.g. over ssh), just show the buffer name
    return vim.api.nvim_buf_get_name(0)
  end
end

local function run_executable()
  local oil = require("oil")
  local entry = oil.get_cursor_entry()
  local dir = oil.get_current_dir()
  if not entry or not dir or entry.type == "directory" then
    return
  end
  local path = dir .. entry.name
  if vim.fn.executable(path) ~= 1 then
    vim.notify(entry.name .. " is not executable", vim.log.levels.WARN)
    return
  end
  vim.ui.input({ prompt = "Args for " .. entry.name .. ": " }, function(args)
    if args == nil then
      return
    end
    vim.cmd("botright new")
    vim.fn.jobstart(vim.fn.shellescape(path) .. " " .. args, { term = true, cwd = dir })
    vim.cmd("startinsert")
  end)
end

require("oil").setup({
  columns = { "permissions", "size", "mtime", "icon" },
  keymaps = {
    ["<C-h>"] = false,
    ["<C-l>"] = false,
    ["<C-k>"] = false,
    ["<C-j>"] = false,
    ["<M-h>"] = "actions.select_split",
    ["gx"] = "actions.open_external",
    ["gX"] = { callback = run_executable, desc = "Run executable under cursor", mode = "n" },
  },
  view_options = {
    show_hidden = true,
  },
  win_options = {
    winbar = "%!v:lua.get_oil_winbar()",
  },
  default_file_explorer = true,
})

vim.keymap.set("n", "-", "<CMD>Oil<CR>", { desc = "Open in current directory" })
