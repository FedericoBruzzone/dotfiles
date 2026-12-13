---@type vim.lsp.Config
return {
    cmd = function(dispatchers, config)
        local root = config.root_dir
        local cmd = { 'mlir-pdll-lsp-server' }
        if root then
            local local_exe = vim.fs.joinpath(root, 'build/bin/mlir-pdll-lsp-server')
            if vim.fn.executable(local_exe) == 1 then cmd[1] = local_exe end
            local db = vim.fs.joinpath(root, 'build/pdll_compile_commands.yml')
            if vim.uv.fs_stat(db) then
                table.insert(cmd, '--pdll-compilation-database=' .. db)
            end
        end
        return vim.lsp.rpc.start(cmd, dispatchers, { cwd = root })
    end,
    filetypes = { 'pdll' },
    root_markers = { '.git' },
}
