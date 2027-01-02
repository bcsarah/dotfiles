return {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    build = ":TSUpdate",
    lazy = false,

    config = function()
        require("nvim-treesitter").setup()

        require("nvim-treesitter").install({
            "markdown",
            "markdown_inline",
            "lua",
            "nix",
            "c",
            "html",
            "css",
            "javascript",
        })

        vim.api.nvim_create_autocmd("FileType", {
            pattern = {
                "markdown",
                "lua",
                "nix",
                "c",
                "html",
                "css",
                "javascript",
            },

            callback = function()
                -- Syntax highlighting
                vim.treesitter.start()

                -- Indentation
                vim.bo.indentexpr =
                    "v:lua.require'nvim-treesitter'.indentexpr()"
            end,
        })
    end,
}
