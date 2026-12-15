vim.pack.add({
    { src = "https://github.com/lewis6991/gitsigns.nvim" },                                                     -- git signs
    { src = "https://github.com/saghen/blink.cmp",                         version = vim.version.range("^1") }, -- to lsp completion
    { src = "https://github.com/github/copilot.vim" },                                                          -- copilot
    { src = "https://github.com/nvim-tree/nvim-tree.lua" },                                                     -- tree
    { src = "https://github.com/nvim-tree/nvim-web-devicons" },                                                 -- icons
    { src = "https://github.com/nvim-telescope/telescope.nvim" },                                               -- telescope
    { src = "https://github.com/nvim-lua/plenary.nvim" },                                                       -- plenary
    { src = "https://github.com/nvim-telescope/telescope-fzf-native.nvim", build = "make" },                    -- fzf native
    { src = "https://github.com/windwp/nvim-autopairs" },                                                       -- auto pairs
    { src = "https://github.com/rmagatti/auto-session" },                                                       -- auto session
    { src = "https://github.com/folke/trouble.nvim" },                                                          -- trouble
    { src = "https://github.com/NeogitOrg/neogit" },                                                            -- neogit
    { src = "https://github.com/sindrets/diffview.nvim" },                                                      -- diff view
    { src = "https://github.com/pwntester/octo.nvim" },                                                         -- github integration
    { src = "https://github.com/linrongbin16/gitlinker.nvim" },                                                 -- github link
    { src = "https://github.com/hat0uma/csvview.nvim" },                                                        -- csv viewer
    { src = "https://github.com/akinsho/bufferline.nvim" },                                                     -- buffer line
    { src = "https://github.com/nvim-lualine/lualine.nvim" },                                                   -- lua line
    { src = "https://github.com/folke/which-key.nvim" },                                                        -- which key
    { src = "https://github.com/MagicDuck/grug-far.nvim" },                                                     -- find and replace
    { src = "https://github.com/karb94/neoscroll.nvim" },                                                       -- scroll bar
    { src = "https://github.com/lewis6991/satellite.nvim" },                                                    -- scroll bar
    { src = "https://github.com/catppuccin/nvim" }
})


-- { src = "https://github.com/MeanderingProgrammer/render-markdown.nvim" },
-- require('render-markdown').setup({})


require("catppuccin").setup({
    flavour = "mocha", -- latte, frappe, macchiato, mocha
    auto_integrations = true,
    color_overrides = { mocha = { base = "#000000", mantle = "#000000", crust = "#000000" } },
})
vim.cmd('colorscheme catppuccin-nvim')

require('which-key').setup({})
require('which-key').add({
    { "<leader>c", group = "Code / Copilot" },
    { "<leader>e", group = "Explorer / Diagnostics" },
    { "<leader>f", group = "Find (Telescope)" },
    { "<leader>g", group = "Git" },
    { "<leader>l", group = "Live grep" },
    { "<leader>o", group = "Octo (GitHub)" },
    { "<leader>p", group = "Path" },
    { "<leader>x", group = "Trouble" },
})
require('grug-far').setup({
    mappings = { -- Keys to be mapped to their corresponding default scrolling animation
        '<C-u>', '<C-d>',
        '<C-b>', '<C-f>',
        '<C-y>', '<C-e>',
        'zt', 'zz', 'zb',
    },
    hide_cursor = true,          -- Hide cursor while scrolling
    stop_eof = true,             -- Stop at <EOF> when scrolling downwards
    respect_scrolloff = false,   -- Stop scrolling when the cursor reaches the scrolloff margin of the file
    cursor_scrolls_alone = true, -- The cursor will keep on scrolling even if the window cannot scroll further
    duration_multiplier = 1.0,   -- Global duration multiplier
    easing = 'linear',           -- Default easing function
    pre_hook = nil,              -- Function to run before the scrolling animation starts
    post_hook = nil,             -- Function to run after the scrolling animation ends
    performance_mode = false,    -- Disable "Performance Mode" on all buffers.
    ignored_events = {           -- Events ignored while scrolling
        'WinScrolled', 'CursorMoved'
    },

})
require('satellite').setup({})
require('neoscroll').setup({})
require('gitsigns').setup({ signcolumn = true })
require("nvim-autopairs").setup({})
require("auto-session").setup({})
require('trouble').setup({})
require('neogit').setup({ integrations = { diffview = true, telescope = true } })
require('diffview').setup({})
require('octo').setup({ picker = "telescope", enable_builtin = true })
require('gitlinker').setup()
require('csvview').setup({
    parser = { comments = { "#", "//" } },
    view = { display_mode = "border" },
    keymaps = {
        textobject_field_inner = { "if", mode = { "o", "x" } },
        textobject_field_outer = { "af", mode = { "o", "x" } },
        jump_next_field_end = { "<Tab>", mode = { "n", "v" } },
        jump_prev_field_end = { "<S-Tab>", mode = { "n", "v" } },
        jump_next_row = { "<Enter>", mode = { "n", "v" } },
        jump_prev_row = { "<S-Enter>", mode = { "n", "v" } },
    },
})
vim.api.nvim_create_autocmd("FileType", {
    pattern = "csv",
    callback = function() require('csvview').enable() end,
})
require("bufferline").setup({})
require("lualine").setup({})

local k = vim.keymap.set
k("n", "<leader>gg", "<cmd>Neogit<cr>", { desc = "Neogit" })
k("n", "<leader>oi", "<cmd>Octo issue list<cr>", { desc = "List GitHub Issues" })
k("n", "<leader>op", "<cmd>Octo pr list<cr>", { desc = "List GitHub PRs" })
k("n", "<leader>oP", "<cmd>Octo search pr is:open involves:@me<cr>", { desc = "My GitHub PRs (involved)" })
k("n", "<leader>od", "<cmd>Octo discussion list<cr>", { desc = "List GitHub Discussions" })
k("n", "<leader>on", "<cmd>Octo notification list<cr>", { desc = "List GitHub Notifications" })
k("n", "<leader>os", function()
    require("octo.utils").create_base_search_command({ include_current_repo = true })
end, { desc = "Search GitHub" })

k("n", "<leader>xx", "<cmd>Trouble diagnostics toggle<cr>", { desc = "Diagnostics (Trouble)" })
k("n", "<leader>xX", "<cmd>Trouble diagnostics toggle filter.buf=0<cr>", { desc = "Buffer Diagnostics (Trouble)" })
k("n", "<leader>cs", "<cmd>Trouble symbols toggle focus=false win.position=left<cr>", { desc = "Symbols (Trouble)" })
k("n", "<leader>cl", "<cmd>Trouble lsp toggle focus=false win.position=left<cr>",
    { desc = "LSP Definitions / references / ... (Trouble)" })

vim.g.copilot_enabled = 0
vim.api.nvim_set_keymap('n', '<leader>ce', ':Copilot enable<CR>', { noremap = true, desc = "Copilot enable" })
vim.api.nvim_set_keymap('n', '<leader>cd', ':Copilot disable<CR>', { noremap = true, desc = "Copilot disable" })
vim.api.nvim_set_keymap('i', '<C-l>', '<Plug>(copilot-accept-word)',
    { noremap = true, silent = true, desc = "Copilot accept word" })

require('blink.cmp').setup({
    enabled = function()
        return vim.bo.buftype ~= 'prompt'
    end,
    fuzzy = { implementation = 'prefer_rust_with_warning' },
    signature = { enabled = true },
    keymap = {
        preset = "default",
        ['<CR>'] = { 'accept', 'fallback' },
    },

    appearance = {
        use_nvim_cmp_as_default = true,
        nerd_font_variant = "normal",
    },

    completion = {
        documentation = {
            auto_show = true,
            auto_show_delay_ms = 200,
        }
    },

    cmdline = {
        keymap = {
            preset = 'inherit',
            ['<CR>'] = { 'accept_and_enter', 'fallback' },
        },
    },

    sources = { default = { "lsp" } }
})

require('nvim-tree').setup({
    diagnostics = {
        enable = true,
        show_on_dirs = true,
        icons = {
            hint = "",
            info = "",
            warning = "",
            error = "",
        },
    },
    view = {
        width = 25,
        -- side = "right",
        -- relativenumber = true,
    },
    renderer = {
        indent_markers = { enable = true, },
        highlight_git = true,
    },
    filters = {
        custom = {},
    },
    git = {
        ignore = false,
    },
    actions = {
        open_file = {
            quit_on_open = false, -- Do not close the tree when opening a file
        },
    },
    on_attach = function(bufnr)
        local tree_api = require("nvim-tree.api")
        -- Keep every default mapping
        tree_api.config.mappings.default_on_attach(bufnr)
        -- The default <C-]> (CD) cannot be typed on an Italian keyboard, where "]" needs Option+Shift.
        -- "=" enters the directory under the cursor, next to the default "-", which goes up.
        vim.keymap.set("n", "=", tree_api.tree.change_root_to_node,
            { buffer = bufnr, noremap = true, silent = true, nowait = true, desc = "nvim-tree: CD" })
    end,
})

local api = require "nvim-tree.api"
local gopts = { noremap = true, silent = true }
vim.keymap.set("n", "<D-b>", api.tree.toggle, vim.tbl_extend("force", gopts, { desc = "nvim-tree: Toggle" }))
vim.keymap.set("n", "<leader>r", api.tree.reload, vim.tbl_extend("force", gopts, { desc = "nvim-tree: Refresh" }))
vim.keymap.set("n", "<leader>n", api.tree.find_file, vim.tbl_extend("force", gopts, { desc = "nvim-tree: Find File" }))
vim.keymap.set("n", "<leader>ec", api.tree.collapse_all,
    vim.tbl_extend("force", gopts, { desc = "nvim-tree: Collapse All" }))

-- Close nvim-tree if it's the last window open
vim.api.nvim_create_autocmd("QuitPre", {
    callback = function()
        local invalid_win = {}
        local wins = vim.api.nvim_list_wins()
        for _, w in ipairs(wins) do
            local bufname = vim.api.nvim_buf_get_name(vim.api.nvim_win_get_buf(w))
            if bufname:match("NvimTree_") ~= nil then
                table.insert(invalid_win, w)
            end
        end
        if #invalid_win == #wins - 1 then
            -- Should quit, so we close all invalid windows.
            for _, w in ipairs(invalid_win) do vim.api.nvim_win_close(w, true) end
        end
    end
})

-- Scheduled so it runs after auto-session has restored the session
vim.api.nvim_create_autocmd("VimEnter", {
    callback = function()
        vim.schedule(function()
            if not api.tree.is_visible() then
                api.tree.open()
                vim.cmd("wincmd p")
            end
        end)
    end,
})

-- <C-q> quickfix list
local builtin = require('telescope.builtin')
vim.keymap.set('n', '<D-p>', builtin.find_files, { desc = "Find files" })
vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = "Find files" })
vim.keymap.set('n', '<leader>fd',
    function() builtin.find_files({ cwd = vim.fn.input("Dir: ", vim.fn.getcwd(), "dir") }) end,
    { desc = "Find files in prompted dir" })
vim.keymap.set('n', '<leader>lf', builtin.live_grep, { desc = "Live grep" })
vim.keymap.set('n', '<leader>ld',
    function() builtin.live_grep({ search_dirs = { vim.fn.input("Dir: ", vim.fn.getcwd(), "dir") } }) end,
    { desc = "Grep in prompted dir" })
vim.keymap.set('n', '<leader>gb', builtin.git_branches, { desc = "Git branches" })
vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = "Buffers" })
vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = "Help tags" })
-- vim.keymap.set('n', '<leader>f.', function() builtin.find_files({ cwd = vim.fn.expand("%:p:h") }) end,
--     { desc = "Find files in current file's dir" })
-- vim.keymap.set('n', '<leader>l.', function() builtin.live_grep({ search_dirs = { vim.fn.expand("%:p:h") } }) end,
--     { desc = "Grep in current file's dir" })
-- vim.keymap.set('n', '<leader>fg', builtin.git_files, { desc = "Git files" })


--- OLD ---
-- { src = "https://github.com/mason-org/mason.nvim" }, require("mason").setup({})
