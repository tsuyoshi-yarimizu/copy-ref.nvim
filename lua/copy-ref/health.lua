local M = {}

function M.check()
  vim.health.start("Requirements")

  local nvim_version = tostring(vim.version())
  if vim.fn.has("nvim-0.11") == 1 then
    vim.health.ok("Neovim " .. nvim_version)
  else
    vim.health.error("Neovim 0.11+ is required, found " .. nvim_version)
  end

  if vim.fn.has("clipboard") == 1 then
    vim.health.ok("Clipboard provider found")
  else
    vim.health.error("Clipboard provider not found", "See :help clipboard")
  end
end

return M
