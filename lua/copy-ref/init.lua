local M = {}

local defaults = {
  notify = true,
  root_markers = { ".git" },
}

local config = vim.deepcopy(defaults)

local function generate_copy_str(opts)
  local filename = vim.api.nvim_buf_get_name(0)
  if filename == "" then
    return
  end

  local pj_root = vim.fs.root(0, config.root_markers)
  local path = pj_root and vim.fs.relpath(pj_root, filename) or filename

  local v_line = vim.fn.line("v")
  local cursor_line = vim.fn.line(".")
  local first = opts.first or math.min(v_line, cursor_line)
  local last = opts.last == nil or math.max(v_line, cursor_line)
  local display_row_number = first == last and first or first .. "-" .. last

  return path .. ":" .. display_row_number
end

function M.copy(opts)
  opts = opts or {}
  local res = generate_copy_str(opts)
  if res == nil then
    vim.notify("copy-ref: filename empty.", vim.log.levels.WARN)
    return
  end

  vim.fn.setreg("+", res)
  if config.notify then
    vim.notify("copy-ref: copied!!: " .. res)
  end
end

function M.setup(opts)
  config = vim.tbl_deep_extend("force", defaults, opts or {})
  vim.validate("notify", config.notify, "boolean")
  vim.validate("root_markers", config.root_markers, { "string", "table" })
end

return M
