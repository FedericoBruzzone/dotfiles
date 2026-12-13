-- Built-in gr* LSP defaults overlap the custom gr mapping below and delay it by timeoutlen
for _, lhs in ipairs({ 'gra', 'gri', 'grn', 'grr', 'grt', 'grx' }) do
    pcall(vim.keymap.del, 'n', lhs)
end
pcall(vim.keymap.del, 'x', 'gra')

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

-- Some servers (e.g. tblgen-lsp-server for `include "..."`) expose a file only
-- as a document link, and the built-in gx opens it outside Neovim
local function definition_or_link()
    local buf = vim.api.nvim_get_current_buf()
    for _, client in ipairs(vim.lsp.get_clients({ bufnr = buf, method = 'textDocument/documentLink' })) do
        local pos = vim.lsp.util.make_position_params(0, client.offset_encoding).position
        local res = client:request_sync('textDocument/documentLink',
            { textDocument = vim.lsp.util.make_text_document_params(buf) }, 1000, buf)
        for _, link in ipairs(res and res.result or {}) do
            local s, e = link.range.start, link.range['end']
            if link.target and vim.startswith(link.target, 'file://')
                and (pos.line > s.line or (pos.line == s.line and pos.character >= s.character))
                and (pos.line < e.line or (pos.line == e.line and pos.character < e.character))
            then
                vim.cmd.edit(vim.fn.fnameescape(vim.uri_to_fname(link.target)))
                return
            end
        end
    end
    vim.lsp.buf.definition()
end

vim.api.nvim_create_autocmd('LspAttach', {
    group = vim.api.nvim_create_augroup('my.lsp', {}),
    callback = function(args)
        local client = assert(vim.lsp.get_client_by_id(args.data.client_id))
        local buf    = args.buf
        local map    = function(mode, lhs, rhs, desc) vim.keymap.set(mode, lhs, rhs, { buffer = buf, desc = desc }) end

        map('n', 'K', vim.lsp.buf.hover, "LSP hover")
        map('n', 'gd', definition_or_link, "Go to definition")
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
