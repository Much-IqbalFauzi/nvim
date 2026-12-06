return {
    {
        "lukas-reineke/indent-blankline.nvim",
        main = "ibl",
        opts = {
            indent = {
                char = "│",
                tab_char = "│",
            },
            scope = {
                enabled = true,
                char = "┃",
                show_start = false,
                show_end = false,
            },
            exclude = {
                filetypes = {
                    "help",
                    "lazy",
                    "neo-tree",
                    "notify",
                    "terminal",
                },
            },
        },
        config = function(_, opts)
            vim.api.nvim_set_hl(0, "IblIndent", { link = "LineNr" })
            vim.api.nvim_set_hl(0, "IblScope", { link = "CursorLineNr" })
            require("ibl").setup(opts)
        end,
    },
}
