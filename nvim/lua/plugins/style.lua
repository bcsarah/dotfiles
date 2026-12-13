return {
    -- theme
    {
        "ficd0/ashen.nvim",
        priority = 1000,
        config = function()
            vim.cmd.colorscheme("ashen")

            vim.api.nvim_set_hl(0, "SignColumn", {
                bg = "#121212",
            })
        end,
    },

    -- line
    {
        "beauwilliams/statusline.lua",
        config = function()
            require("statusline").setup({
                match_colorscheme = false,
                tabline = true,
                lsp_diagnostics = true,
                ale_diagnostics = false,
            })
        end,
    },

    -- center cmdline
    {
        "rachartier/tiny-cmdline.nvim",
        init = function()
            vim.o.cmdheight = 0
        end,
        opts = {
            position = {
                y = "35%",
            },
        },
    },
    
    -- search lens
    {
        "kevinhwang91/nvim-hlslens",
        config = function()
            require("hlslens").setup()

            local kopts = { noremap = true, silent = true }

            vim.keymap.set("n", "n", [[<Cmd>execute('normal! ' . v:count1 . 'n')<CR><Cmd>lua require('hlslens').start()<CR>]], kopts)
            vim.keymap.set("n", "N", [[<Cmd>execute('normal! ' . v:count1 . 'N')<CR><Cmd>lua require('hlslens').start()<CR>]], kopts)

            vim.keymap.set("n", "*", [[*<Cmd>lua require('hlslens').start()<CR>]], kopts)
            vim.keymap.set("n", "#", [[#<Cmd>lua require('hlslens').start()<CR>]], kopts)
            vim.keymap.set("n", "g*", [[g*<Cmd>lua require('hlslens').start()<CR>]], kopts)
            vim.keymap.set("n", "g#", [[g#<Cmd>lua require('hlslens').start()<CR>]], kopts)

            vim.keymap.set("n", "<Leader>l", "<Cmd>noh<CR>", kopts)
        end,
    },
    
    -- css colors
    {
        "brenoprata10/nvim-highlight-colors",
        config = function()
            require("nvim-highlight-colors").setup({})
        end
    },
    
    -- oneliners
    { "lewis6991/gitsigns.nvim" },
}
