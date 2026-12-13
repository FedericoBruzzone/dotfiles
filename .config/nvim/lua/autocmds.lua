local autocmd = vim.api.nvim_create_autocmd
local augroup = vim.api.nvim_create_augroup

-- Highlight yanked text
local yank_ns = vim.api.nvim_create_namespace('yank_highlight')
autocmd('TextYankPost', {
    pattern = '*',
    group = augroup('YankHighlight', { clear = true }),
    callback = function()
        local buf = vim.api.nvim_get_current_buf()
        local r1  = vim.fn.line("'[") - 1
        local r2  = vim.fn.line("']") - 1
        local c1  = vim.fn.col("'[") - 1
        local c2  = vim.fn.col("']")
        vim.api.nvim_buf_clear_namespace(buf, yank_ns, 0, -1)
        for row = r1, r2 do
            vim.api.nvim_buf_add_highlight(buf, yank_ns, 'IncSearch', row,
                row == r1 and c1 or 0,
                row == r2 and c2 or -1)
        end
        vim.defer_fn(function()
            pcall(vim.api.nvim_buf_clear_namespace, buf, yank_ns, 0, -1)
        end, 170)
    end,
})

