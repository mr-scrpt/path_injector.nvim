# path-injector.nvim

Save the current file and inject its project-relative path as a comment on the
first line. The comment uses the buffer's `commentstring`, so it works across
languages. If a path comment already exists on the first line it is replaced,
otherwise a new one is prepended.

The project root is detected by walking up for one of: `.git`, `package.json`,
`Makefile`, `lazy-lock.json`. When no root is found, the path falls back to the
file path relative to the current working directory.

## Install (lazy.nvim)

```lua
{
  "mr-scrpt/path_injector.nvim",
  event = "VeryLazy",
  config = function()
    require("path-injector").setup()
  end,
}
```

## Usage

Default mapping (set in `setup()`):

| Mapping          | Action                                         |
| ---------------- | ---------------------------------------------- |
| `<leader><C-s>`  | Save file and inject the relative path comment |

You can also call it directly:

```lua
require("path-injector").save_and_add_path_comment()
```

## License

MIT
