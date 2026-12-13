return {
    "abecodes/tabout.nvim",
    event = "InsertEnter",
    dependencies = {
        "nvim-treesitter/nvim-treesitter",
    },
    opts = {
        tabkey = "<Tab>",
        backwards_tabkey = "<S-Tab>",
        act_as_tab = true,
        act_as_shift_tab = false,
        enable_backwards = true,
        completion = true,
        ignore_beginning = true,
        tabouts = {
            { open = "'", close = "'" },
            { open = '"', close = '"' },
            { open = "`", close = "`" },
            { open = "(", close = ")" },
            { open = "[", close = "]" },
            { open = "{", close = "}" },
        },
        exclude = {},
    },
    config = function(_, opts)
        require("tabout").setup(opts)
    end,
}
