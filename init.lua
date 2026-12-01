-- Neovim configuration

local opt = vim.opt

-- Show line numbers and keep some context around the cursor.
opt.number = true
opt.relativenumber = true
opt.cursorline = true
opt.scrolloff = 4
opt.signcolumn = "yes"

-- Use four spaces for indentation unless a filetype overrides it.
opt.expandtab = true
opt.tabstop = 4
opt.shiftwidth = 4
opt.softtabstop = 4

-- Match case when the search contains an uppercase letter.
opt.ignorecase = true
opt.smartcase = true

-- Open new splits below or to the right of the current window.
opt.splitbelow = true
opt.splitright = true

opt.mouse = "a"
opt.undofile = true

vim.g.mapleader = " "
vim.g.maplocalleader = " "
opt.timeoutlen = 400
opt.termguicolors = true
vim.keymap.set("i", "jk", "<Esc>", { desc = "Return to Normal mode" })

vim.diagnostic.config({ virtual_text = true })
vim.keymap.set("n", "<leader>d", vim.diagnostic.open_float, { desc = "Show line diagnostics" })

vim.api.nvim_create_autocmd("LspAttach", {
    group = vim.api.nvim_create_augroup("UserLsp", { clear = true }),
    callback = function(event)
        local function map(lhs, rhs, desc)
            vim.keymap.set("n", lhs, rhs, { buffer = event.buf, desc = desc })
        end

        map("gd", vim.lsp.buf.definition, "Go to definition")
        map("grr", "<cmd>Telescope lsp_references<cr>", "Find references")
        map("<leader>rn", vim.lsp.buf.rename, "Rename symbol")
        map("<leader>ca", vim.lsp.buf.code_action, "Code action")
    end,
})

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.uv.fs_stat(lazypath) then
    local output = vim.fn.system({
        "git", "clone", "--filter=blob:none", "--branch=stable",
        "https://github.com/folke/lazy.nvim.git", lazypath,
    })
    if vim.v.shell_error ~= 0 then
        vim.schedule(function()
            vim.notify("Could not install lazy.nvim:\n" .. output, vim.log.levels.ERROR)
        end)
        return
    end
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
    {
        "folke/tokyonight.nvim",
        priority = 1000,
        config = function()
            require("tokyonight").setup({
                style = "night",
                transparent = true,
                on_colors = function(colors)
                    colors.bg = "#141310"
                    colors.bg_dark = "#100F0C"
                    colors.bg_float = colors.bg_dark
                    colors.bg_sidebar = colors.bg_dark
                    colors.bg_highlight = "#252117"
                    colors.bg_visual = "#453819"
                    colors.fg = "#F1E6CA"
                    colors.fg_dark = "#CBBE9E"
                    colors.comment = "#A79A7D"
                    colors.yellow = "#EAC456"
                    colors.orange = "#E5AB61"
                    colors.blue = "#E7BD63"
                    colors.magenta = "#DDAF72"
                end,
                on_highlights = function(hl, colors)
                    hl.CursorLineNr = { fg = colors.yellow, bold = true }
                    hl.LineNr = { fg = colors.comment }
                    hl.Search = { bg = colors.yellow, fg = colors.bg }
                    hl.IncSearch = { bg = colors.orange, fg = colors.bg, bold = true }
                end,
            })
            vim.cmd.colorscheme("tokyonight")
        end,
    },
    { "nvim-lualine/lualine.nvim", opts = { options = { icons_enabled = false } } },
    {
        "stevearc/oil.nvim",
        opts = { columns = {} },
        keys = { { "<leader>e", "<cmd>Oil<cr>", desc = "Open file explorer" } },
    },
    {
        "nvim-telescope/telescope.nvim",
        dependencies = { "nvim-lua/plenary.nvim" },
        cmd = "Telescope",
        keys = {
            { "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "Find files" },
            { "<leader>fg", "<cmd>Telescope live_grep<cr>", desc = "Search project text" },
            { "<leader>fb", "<cmd>Telescope buffers<cr>", desc = "Find buffers" },
            { "<leader>fd", "<cmd>Telescope diagnostics<cr>", desc = "Find diagnostics" },
        },
    },
    { "folke/which-key.nvim", event = "VeryLazy", opts = {} },
    { "lewis6991/gitsigns.nvim", opts = {} },
    { "windwp/nvim-autopairs", event = "InsertEnter", opts = {} },
    {
        "nvim-treesitter/nvim-treesitter",
        branch = "main",
        build = ":TSUpdate",
        config = function()
            local parsers = { "bash", "c", "cpp", "css", "html", "javascript", "json",
                "lua", "markdown", "markdown_inline", "python", "typescript", "vim", "yaml" }
            if vim.fn.executable("tree-sitter") == 1 then
                require("nvim-treesitter").install(parsers)
            end

            vim.api.nvim_create_autocmd("FileType", {
                group = vim.api.nvim_create_augroup("UserTreesitter", { clear = true }),
                callback = function(event)
                    pcall(vim.treesitter.start, event.buf)
                end,
            })
        end,
    },
    {
        "saghen/blink.cmp",
        version = "1.*",
        dependencies = { "rafamadriz/friendly-snippets" },
        opts = {
            keymap = { preset = "default" },
            fuzzy = { implementation = "lua" },
            signature = { enabled = true },
        },
    },
    {
        "mason-org/mason-lspconfig.nvim",
        dependencies = {
            { "mason-org/mason.nvim", opts = {} },
            "neovim/nvim-lspconfig",
            "saghen/blink.cmp",
        },
        config = function()
            vim.lsp.config("*", {
                capabilities = require("blink.cmp").get_lsp_capabilities(),
            })
            require("mason-lspconfig").setup({
                ensure_installed = { "lua_ls", "pyright", "bashls", "ts_ls", "clangd" },
            })
        end,
    },
    {
        "stevearc/conform.nvim",
        opts = {
            formatters_by_ft = {
                lua = { "stylua" },
                python = { "ruff_format" },
                javascript = { "prettier" },
                typescript = { "prettier" },
            },
        },
        keys = {
            {
                "<leader>cf",
                function()
                    require("conform").format({ async = true, lsp_format = "fallback" })
                end,
                desc = "Format buffer",
            },
        },
    },
})
