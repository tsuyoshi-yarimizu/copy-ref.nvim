# copy-ref.nvim

Copy a reference to the current file and line(s), like `lua/foo/init.lua:12`
or `lua/foo/init.lua:3-6`, to the system clipboard. Handy for pasting into
chats, issues, code reviews or AI assistants.

## Features

- Copies `path:line` in Normal mode, and `path:first-last` for a Visual selection
- `:CopyRef` command that accepts any range (`:3,6CopyRef`, `:%CopyRef`, `:'<,'>CopyRef`)
- Paths are relative to the project root (the nearest `.git` by default), or
  absolute outside a project
- No default key mappings: map `<Plug>(CopyRef)` to the keys you like
- Works without calling `setup()`

## Requirements

- Neovim 0.11 or later
- A clipboard provider for the `+` register (see `:h clipboard`)

Run `:checkhealth copy-ref` to check them.

## Installation

### [lazy.nvim](https://github.com/folke/lazy.nvim)

```lua
{
  "tsuyoshi-yarimizu/copy-ref.nvim",
  -- Without this, `keys` makes the plugin lazy-loaded,
  -- and :CopyRef is not available until the first key press.
  lazy = false,
  keys = {
    { "<leader>yr", "<Plug>(CopyRef)", mode = { "n", "x" }, desc = "Copy file reference" },
  },
  opts = {},
}
```

### vim.pack (Neovim 0.12 or later)

```lua
vim.pack.add({ "https://github.com/tsuyoshi-yarimizu/copy-ref.nvim" })

vim.keymap.set({ "n", "x" }, "<leader>yr", "<Plug>(CopyRef)", { desc = "Copy file reference" })
```

## Usage

| Action                          | Copied text                 |
| ------------------------------- | --------------------------- |
| `<leader>yr` in Normal mode     | `lua/foo/init.lua:12`       |
| `<leader>yr` in Visual mode     | `lua/foo/init.lua:3-6`      |
| `:CopyRef`                      | the cursor line             |
| `:3,6CopyRef`                   | lines 3 to 6                |
| `:%CopyRef`                     | the whole buffer            |
| `:'<,'>CopyRef`                 | the last Visual selection   |

In Visual mode, the mapping leaves Visual mode after copying.

You can also call it from Lua:

```lua
-- Copy a reference to lines 10 to 20
require("copy-ref").copy({ first = 10, last = 20 })
```

## Configuration

Calling `setup()` is optional. These are the defaults:

```lua
require("copy-ref").setup({
  -- Show a notification after copying.
  -- The warning for a buffer that is not a file is always shown.
  notify = true,

  -- Markers of the project root, passed to vim.fs.root().
  -- A string or a list of strings.
  root_markers = { ".git" },
})
```

For example, to make paths relative to the nearest `package.json`, falling
back to `.git`:

```lua
require("copy-ref").setup({
  root_markers = { "package.json", ".git" },
})
```

## Documentation

See `:h copy-ref`.

## License

[MIT](LICENSE)
