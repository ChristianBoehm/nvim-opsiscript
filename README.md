# nvim-opsiscript

Neovim syntax highlighting and filetype support for `opsi-script` / Opsiscript.

A small standalone Neovim plugin that adds Opsiscript file detection, Vim syntax highlighting, and a minimal helper for wiring the separate Go-based language server.

## Related projects

- [go-opsiscript-lsp](https://github.com/ChristianBoehm/go-opsiscript-lsp)
- [opsi-script manual](https://docs.opsi.org/opsi-docs-en/4.3/opsi-script-manual/opsi-script-manual.html)
- Coming soon: [Opsiscript syntax for VS Code](https://github.com/ChristianBoehm/vscode-opsiscript-syntax)

## Features

- File detection for:
  - `*.opsiscript`
  - `*.opsiinc`
- Vim syntax highlighting for:
  - section headers and typed sections
  - variables and constants
  - strings, booleans, numbers, and operators
  - control flow keywords and common commands
  - section calls and function-style calls
- Minimal Lua entrypoint at `require("opsiscript")`
- Optional `lsp_config(server_path, opts)` helper for LSP setup

## Requirements

- **Neovim 0.11 or later** (uses `vim.lsp.config()` / `vim.lsp.enable()` APIs)
- No mandatory runtime dependencies for syntax highlighting itself

## Install

### lazy.nvim

Add to your plugin list in `~/.config/nvim/init.lua`:

```lua
{
  "ChristianBoehm/nvim-opsiscript",
}
```

### Local path

If you want to load the plugin from a local checkout:

```lua
{
  dir = "/path/to/nvim-opsiscript",
  name = "opsiscript",
}
```

## Optional LSP setup

For LSP features, use the separate [`go-opsiscript-lsp`](https://github.com/ChristianBoehm/go-opsiscript-lsp) server.

### Basic setup

```lua
local capabilities = require("cmp_nvim_lsp").default_capabilities()
capabilities.textDocument.completion.completionItem.snippetSupport = true

vim.lsp.config("opsiscript_lsp", require("opsiscript").lsp_config(
  "/path/to/go-opsiscript-lsp/go-opsiscript-lsp",
  { capabilities = capabilities }
))

vim.lsp.enable("opsiscript_lsp")
```

### Manual / full-control setup

If you prefer to define the config yourself without the helper:

```lua
local capabilities = require("cmp_nvim_lsp").default_capabilities()
capabilities.textDocument.completion.completionItem.snippetSupport = true

vim.lsp.config("opsiscript_lsp", {
  cmd = { "/path/to/go-opsiscript-lsp/go-opsiscript-lsp" },
  filetypes = { "opsiscript", "opsiinc" },
  root_markers = { ".git", "OPSI", "CLIENT_DATA" },
  capabilities = capabilities,
  flags = { debounce_text_changes = 200 },
})

vim.lsp.enable("opsiscript_lsp")
```

### `lsp_config(server_path, opts)` reference

The helper accepts an optional second argument to override or extend any default field:

```lua
require("opsiscript").lsp_config(server_path, opts)
```

| Parameter | Type | Description |
|---|---|---|
| `server_path` | `string` | Absolute path to the `go-opsiscript-lsp` binary |
| `opts` | `table?` | Optional overrides merged on top of the defaults (deep merge) |

Defaults provided by the helper:

```lua
{
  cmd        = { server_path },
  filetypes  = { "opsiscript", "opsiinc" },
  root_markers = { ".git", "OPSI", "CLIENT_DATA" },
}
```

Any field in `opts` takes precedence over these defaults.

## Plugin layout

```
ftdetect/opsiscript.vim   registers the opsiscript filetype
syntax/opsiscript.vim     defines highlighting rules
lua/opsiscript/init.lua   Lua module and LSP helper
```

## Conventions

- Vimscript under `ftdetect/` and `syntax/`
- Lua module under `lua/opsiscript/`
- No forced global setup step for basic highlighting
- Optional `setup()` entrypoint reserved for future expansion

## Scope

This plugin focuses on syntax highlighting and filetype support. It does not yet add indentation, text objects, motions, comment helpers, or formatter integration.

## License

MIT
