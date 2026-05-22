# nvim-opsiscript

Neovim syntax highlighting and filetype support for `opsi-script` / Opsiscript.

This plugin is a small standalone Neovim plugin that adds Opsiscript file detection, Vim syntax highlighting, and a minimal helper for wiring the separate Go-based language server.

## Related projects

- [go-opsiscript-lsp](https://github.com/ChristianBoehm/go-opsiscript-lsp)
- [opsi-script manual](https://docs.opsi.org/opsi-docs-en/4.3/opsi-script-manual/opsi-script-manual.html)
- Coming soon - [Opsiscript syntax for VS Code](https://github.com/ChristianBoehm/vscode-opsiscript-syntax)

## Features

- file detection for:
  - `*.opsiscript`
  - `*.opsiinc`
- Vim syntax highlighting for:
  - section headers
  - typed sections
  - variables
  - constants
  - strings
  - control flow keywords
  - common commands
  - section calls
  - function-style calls
  - booleans, numbers, and operators
- minimal Lua entrypoint at `require("opsiscript")`
- optional `lsp_config(server_path)` helper for local `nvim-lspconfig` setup

## Requirements

- Neovim
- no mandatory runtime dependencies for syntax highlighting itself

## Install

### lazy.nvim

**File to edit:** `~/.config/nvim/init.lua`

**Option to add** to your plugin list:

```lua
{
  "ChristianBoehm/nvim-opsiscript",
}
```

### Local path

**File to edit:** `~/.config/nvim/init.lua`

**Option to add** if you want to load the plugin from a local checkout:

```lua
{
  dir = "/path/to/nvim-opsiscript",
  name = "opsiscript",
}
```

## Optional LSP setup

For LSP features, use the separate [`go-opsiscript-lsp`](https://github.com/ChristianBoehm/go-opsiscript-lsp) project.

**File to edit:** `~/.config/nvim/init.lua`

**Option to add** alongside your existing `nvim-lspconfig` setup:

```lua
local capabilities = require("cmp_nvim_lsp").default_capabilities()
capabilities.textDocument.completion.completionItem.snippetSupport = true

local opsiscript = require("opsiscript")

vim.lsp.config("opsiscript_lsp", opsiscript.lsp_config(
  "/path/to/go-opsiscript-lsp/go-opsiscript-lsp"
))

vim.lsp.enable("opsiscript_lsp")
```

## Plugin layout

- `ftdetect/opsiscript.vim` - registers the `opsiscript` filetype
- `syntax/opsiscript.vim` - defines highlighting rules
- `lua/opsiscript/init.lua` - minimal Lua module and LSP helper

## Conventions

This plugin follows the usual small Neovim plugin structure:

- Vimscript under `ftdetect/` and `syntax/`
- Lua module under `lua/opsiscript/`
- no forced global setup step for basic highlighting
- optional `setup()` entrypoint for future expansion

## Scope

This plugin currently focuses on syntax highlighting and filetype support. It does not yet add indentation, text objects, motions, comment helpers, or formatter integration.

## Related project

LSP support lives in the separate Go server:

- [github.com/ChristianBoehm/go-opsiscript-lsp](https://github.com/ChristianBoehm/go-opsiscript-lsp)

## License

MIT
