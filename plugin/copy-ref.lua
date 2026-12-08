local function copy(opts) require("copy-ref").copy(opts) end

local description = "Copy a reference to the current file and line(s)"

vim.api.nvim_create_user_command("CopyRef", function(args) copy({ first = args.line1, last = args.line2 }) end, {
  desc = description,
  range = true,
})

vim.keymap.set("n", "<Plug>(CopyRef)", copy, { desc = description })
vim.keymap.set("x", "<Plug>(CopyRef)", function()
  copy()
  vim.cmd.normal({ vim.keycode("<Esc>"), bang = true })
end, { desc = description })
