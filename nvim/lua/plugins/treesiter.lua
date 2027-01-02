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

            callback = function(args)
                -- Syntax highlighting
                vim.treesitter.start()

                -- Indentation
                if args.match == "html" then
                    vim.cmd("runtime! indent/html.vim")
                else
                    vim.bo.indentexpr =
                        "v:lua.require'nvim-treesitter'.indentexpr()"
                end
            end,
        })
    end,
}
