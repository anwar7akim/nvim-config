-- Preview tabs: unmodified buffers are replaced when you open a new file.
-- Once you make a change the buffer becomes permanent.

local preview_buf = nil
local preview_marked = {} -- only buffers freshly opened this session are eligible

local function is_real_buffer(buf)
  if not vim.api.nvim_buf_is_valid(buf) then return false end
  local buftype = vim.api.nvim_get_option_value("buftype", { buf = buf })
  local name = vim.api.nvim_buf_get_name(buf)
  return buftype == "" and name ~= ""
end

local function is_modified(buf)
  if not vim.api.nvim_buf_is_valid(buf) then return true end
  return vim.api.nvim_get_option_value("modified", { buf = buf })
end

-- Only freshly opened buffers are eligible to be previews
vim.api.nvim_create_autocmd({ "BufReadPost", "BufNewFile" }, {
  callback = function()
    local buf = vim.api.nvim_get_current_buf()
    if is_real_buffer(buf) then
      preview_marked[buf] = true
    end
  end,
})

-- When entering a buffer, close the old preview if it's still unmodified
vim.api.nvim_create_autocmd("BufEnter", {
  callback = function()
    local current = vim.api.nvim_get_current_buf()
    if not is_real_buffer(current) then return end

    if preview_buf and preview_buf ~= current and vim.api.nvim_buf_is_valid(preview_buf) then
      if not is_modified(preview_buf) and preview_marked[preview_buf] then
        pcall(vim.api.nvim_buf_delete, preview_buf, {})
        preview_marked[preview_buf] = nil
      end
    end

    -- Only track as preview if freshly opened and unmodified
    if preview_marked[current] and not is_modified(current) then
      preview_buf = current
    else
      preview_buf = nil
    end
  end,
})

-- Any modification permanently removes preview status
vim.api.nvim_create_autocmd({ "TextChanged", "TextChangedI", "TextChangedP" }, {
  callback = function()
    local current = vim.api.nvim_get_current_buf()
    preview_marked[current] = nil
    if preview_buf == current then
      preview_buf = nil
    end
  end,
})

-- Open Neo-tree automatically when Neovim starts
vim.api.nvim_create_autocmd("VimEnter", {
  callback = function()
    -- Don't open if a file was passed as an argument (e.g. nvim somefile.rb)
    if vim.fn.argc() == 0 then
      vim.cmd("Neotree show")
    else
      vim.cmd("Neotree show reveal")
    end
  end,
})

-- Cleanup on buffer close
vim.api.nvim_create_autocmd("BufDelete", {
  callback = function(args)
    preview_marked[args.buf] = nil
    if preview_buf == args.buf then
      preview_buf = nil
    end
  end,
})
