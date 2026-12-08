local function copy(opts) require("copy-ref").copy(opts) end

vim.api.nvim_create_user_command("CopyRef", function(args) copy({ first = args.line1, last = args.line2 }) end, {
  desc = "copy file reference",
  range = true,
})

vim.keymap.set("n", "<Plug>(CopyRef)", copy)
vim.keymap.set("x", "<Plug>(CopyRef)", function()
  copy()
  vim.cmd.normal({ vim.keycode("<Esc>"), bang = true })
end)
