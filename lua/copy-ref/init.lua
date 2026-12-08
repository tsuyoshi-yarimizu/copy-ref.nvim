local M = {}

local defaults = {
  notify = true,
  root_markers = { ".git" },
}

local config = vim.deepcopy(defaults)

local function build_ref(opts)
  local filename = vim.api.nvim_buf_get_name(0)
  if filename == "" or vim.bo.buftype ~= "" then
    return
  end

  local root = vim.fs.root(0, config.root_markers)
  local path = root and vim.fs.relpath(root, filename) or filename

  local v_line = vim.fn.line("v")
  local cursor_line = vim.fn.line(".")
  local first = opts.first or math.min(v_line, cursor_line)
  local last = opts.last or math.max(v_line, cursor_line)
  if first > last then
    first, last = last, first
  end
  local lines = first == last and first or first .. "-" .. last

  return path .. ":" .. lines
end

function M.copy(opts)
  opts = opts or {}
  local ref = build_ref(opts)
  if ref == nil then
    vim.notify("copy-ref: Current buffer is not a file", vim.log.levels.WARN)
    return
  end

  vim.fn.setreg("+", ref)
  if config.notify then
    vim.notify("copy-ref: Copied " .. ref)
  end
end

function M.setup(opts)
  local merged = vim.deepcopy(vim.tbl_deep_extend("force", defaults, opts or {}))
  vim.validate("notify", merged.notify, "boolean")
  vim.validate("root_markers", merged.root_markers, { "string", "table" })

  config = merged
end

return M
