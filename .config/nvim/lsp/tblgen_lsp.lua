---@type vim.lsp.Config
return {
    cmd = function(dispatchers, config)
        local root = config.root_dir
        local cmd = { 'tblgen-lsp-server' }
        if root then
            local local_exe = vim.fs.joinpath(root, 'build/bin/tblgen-lsp-server')
            if vim.fn.executable(local_exe) == 1 then cmd[1] = local_exe end
            -- Without the compilation database, includes cannot be resolved
            local db = vim.fs.joinpath(root, 'build/tablegen_compile_commands.yml')
            if vim.uv.fs_stat(db) then
                table.insert(cmd, '--tablegen-compilation-database=' .. db)
            end
        end
        return vim.lsp.rpc.start(cmd, dispatchers, { cwd = root })
    end,
    filetypes = { 'tablegen' },
    root_markers = { '.git' },
}
