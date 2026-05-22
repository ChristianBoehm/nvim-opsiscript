local M = {}

function M.setup(_opts)
  return nil
end

function M.lsp_config(server_path)
  return {
    cmd = { server_path },
    filetypes = { "opsiscript" },
    root_markers = { ".git" },
  }
end

return M
