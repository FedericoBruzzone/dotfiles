-- Built-in gr* LSP defaults overlap the custom gr mapping below and delay it by timeoutlen
for _, lhs in ipairs({ 'gra', 'gri', 'grn', 'grr', 'grt', 'grx' }) do
    pcall(vim.keymap.del, 'n', lhs)
end
pcall(vim.keymap.del, 'x', 'gra')

-- MLIR, TableGen and PDLL configs live in the llvm-project-toolkit submodule
vim.opt.rtp:append(vim.fs.normalize(vim.fn.resolve(vim.fn.stdpath('config')) .. '/../../.ai/llvm-project-toolkit/nvim'))

vim.lsp.enable({
    "bashls",
    "gopls",
    "lua_ls",
    "texlab",
    "ts_ls",
    "rust-analyzer",
    "clangd",
    "mlir_lsp",
    "tblgen_lsp",
    "pdll_lsp",
    -- "helm_ls",
})

vim.api.nvim_create_autocmd('LspAttach', {
    group = vim.api.nvim_create_augroup('my.lsp', {}),
    callback = function(args)
        local client = assert(vim.lsp.get_client_by_id(args.data.client_id))
        local buf    = args.buf
        local map    = function(mode, lhs, rhs, desc) vim.keymap.set(mode, lhs, rhs, { buffer = buf, desc = desc }) end

        map('n', 'K', vim.lsp.buf.hover, "LSP hover")
        map('n', 'gd', vim.lsp.buf.definition, "Go to definition")
        map('n', 'gD', vim.lsp.buf.declaration, "Go to declaration")
        map('n', 'gi', vim.lsp.buf.implementation, "Go to implementation")
        map('n', 'go', vim.lsp.buf.type_definition, "Go to type definition")
        map('n', 'gr', vim.lsp.buf.references, "References")
        map({ 'n', 'i' }, '<C-k>', vim.lsp.buf.signature_help, "Signature help")
        map('n', '<leader>ee', vim.diagnostic.open_float, "Line diagnostics")
        map('n', '<F2>', vim.lsp.buf.rename, "Rename symbol")
        map({ 'n', 'x' }, '<D-S-i>', function() vim.lsp.buf.format({ async = true }) end, "Format")
        map('n', '<D-.>', vim.lsp.buf.code_action, "Code action")

        -- local excluded_filetypes = {} -- c = true, cpp = true }
        -- if not client:supports_method('textDocument/willSaveWaitUntil')
        --     and client:supports_method('textDocument/formatting')
        --     and not excluded_filetypes[vim.bo[buf].filetype]
        -- then
        --     vim.api.nvim_create_autocmd('BufWritePre', {
        --         group = vim.api.nvim_create_augroup('my.lsp.format', { clear = false }),
        --         buffer = buf,
        --         callback = function()
        --             vim.lsp.buf.format({ bufnr = buf, id = client.id, timeout_ms = 1000 })
        --         end,
        --     })
        -- end
    end,
})

-- vim.diagnostic.config({ virtual_text = true })
vim.diagnostic.config({
    -- virtual_lines = true, -- this gets messy on large code base with tons of errors
    -- Select either virtual lines or text below otherwise it gets messy
    virtual_text = {
        spacing = 4,
        prefix = "●", -- This is fine as a string
    },
    underline = true,
    update_in_insert = false,
    severity_sort = true,
    float = {
        style  = 'minimal',
        border = 'rounded',
        source = 'if_many',
        header = '',
        prefix = '',
    },
    signs = {
        text = {
            [vim.diagnostic.severity.ERROR] = "󰅚 ",
            [vim.diagnostic.severity.WARN] = "󰀪 ",
            [vim.diagnostic.severity.INFO] = "󰋽 ",
            [vim.diagnostic.severity.HINT] = "󰌶 ",
        },
        numhl = {
            [vim.diagnostic.severity.ERROR] = "ErrorMsg",
            [vim.diagnostic.severity.WARN] = "WarningMsg",
        }
    }
})

if vim.lsp.inlay_hint then
    vim.lsp.inlay_hint.enable(true, { 0 })
    -- Toggle inlay hints
    vim.keymap.set('n', 'L', function()
        if vim.lsp.inlay_hint.is_enabled() then
            vim.lsp.inlay_hint.enable(false, { 0 })
        else
            vim.lsp.inlay_hint.enable(true, { 0 })
        end
    end, { desc = "Toggle inlay hints" })
end
