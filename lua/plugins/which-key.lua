return {
    {
        "folke/which-key.nvim",
        event = "VeryLazy",
        opts = {
            preset = "modern",
            delay = 300,
            spec = {
                { "<leader>f", group = "Find" },
                { "<leader>r", group = "Refactor" },
                { "<leader>c", group = "Code" },
                { "<leader>g", group = "Git" },
                { "<leader>t", group = "Terminal" },
                { "<leader>w", desc = "Save file" },
                { "<leader>q", desc = "Quit" },
            },
        },
    },
}
