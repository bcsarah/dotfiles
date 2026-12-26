return {
    -- markdown render
    {
        "MeanderingProgrammer/render-markdown.nvim",
        dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-tree/nvim-web-devicons" },
        opts = {},
    },
 
    -- markdown
    {
        "tadmccorkle/markdown.nvim",
        ft = "markdown",
        opts = {},
    },

    -- table formatter
    {
        "timantipov/md-table-tidy.nvim",
        opts = {
            padding = 1,
            keymap = {
              table_tidy = "<leader>tt",
              table_tidy_all = "<leader>ta",
            },
        }
    },
}
