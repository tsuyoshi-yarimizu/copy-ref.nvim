local function copy() require("copy-ref").copy() end

vim.api.nvim_create_user_command("CopyRef", copy, {
  desc = "copy file reference",
})

vim.keymap.set("n", "<Plug>(CopyRef)", copy)
vim.keymap.set("x", "<Plug>(CopyRef)", function()
  copy()
  vim.cmd.normal({ vim.keycode("<Esc>"), bang = true })
end)
