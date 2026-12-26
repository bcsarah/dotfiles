return {
    -- oneliners
    { "tpope/vim-fugitive" },
    { "alvan/vim-closetag" },
    { "tpope/vim-surround" },
    { "numToStr/Comment.nvim" },

    -- yazi
    {
        "mikavilpas/yazi.nvim",
        version = "*",
        event = "VeryLazy",
        dependencies = {
            { "nvim-lua/plenary.nvim", lazy = true },
        },
        keys = {
            {
                "<leader>e",
                "<cmd>Yazi<cr>",
                desc = "Yazi",
            },
        },
        opts = {
            open_for_directories = true,
        },
        init = function()
            vim.g.loaded_netrwPlugin = 1
        end,
    },

    -- autopairs
    {
        "windwp/nvim-autopairs",
        event = "InsertEnter",
        config = true
    },

    -- lazygit
    {
        "kdheepak/lazygit.nvim",
        lazy = true,
        cmd = {
            "LazyGit",
            "LazyGitConfig",
            "LazyGitCurrentFile",
            "LazyGitFilter",
            "LazyGitFilterCurrentFile",
        },
        dependencies = { "nvim-lua/plenary.nvim", },
        keys = { { "<leader>lg", "<cmd>LazyGit<cr>", desc = "LazyGit" } }
    },

    -- treesj
    {
        "Wansmer/treesj",
        keys = { "<space>m", "<space>j", "<space>s" },
        dependencies = { "nvim-treesitter/nvim-treesitter" },
        config = function()
            require("treesj").setup()
        end,
    },
}
