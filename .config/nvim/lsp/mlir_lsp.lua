-- Prefer the server built by the project (it knows the project's custom dialects),
-- fall back to the one on PATH (upstream dialects only).
local candidates = {
    'build/bin/mlir-lsp-server',
    'build/tools/iree-mlir-lsp-server',
}

---@type vim.lsp.Config
return {
    cmd = function(dispatchers, config)
        local exe = 'mlir-lsp-server'
        for _, rel in ipairs(candidates) do
            local path = vim.fs.joinpath(config.root_dir or '', rel)
            if config.root_dir and vim.fn.executable(path) == 1 then
                exe = path
                break
            end
        end
        return vim.lsp.rpc.start({ exe }, dispatchers, { cwd = config.root_dir })
    end,
    filetypes = { 'mlir' },
    root_markers = { '.git' },
}
