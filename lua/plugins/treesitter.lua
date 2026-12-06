return {
    {
        "nvim-treesitter/nvim-treesitter",
        lazy = false,
        build = ":TSUpdate",
        config = function()
            local ts = require("nvim-treesitter")

            ts.install({
                "bash",
                "c",
                "cpp",
                "c_sharp",
                "css",
                "html",
                "javascript",
                "json",
                "lua",
                "markdown",
                "tsx",
                "typescript",
                "yaml",
                "rust",
                "swift",
                "go",
                "gomod",
                "gosum",
                "gowork",
            })

            vim.api.nvim_create_autocmd("FileType", {
                pattern = {
                    "bash",
                    "c",
                    "cpp",
                    "cs",
                    "css",
                    "html",
                    "javascript",
                    "javascriptreact",
                    "json",
                    "lua",
                    "markdown",
                    "typescript",
                    "typescriptreact",
                    "yaml",
                    "swift",
                    "go",
                    "gomod",
                    "gosum",
                    "gowork",
                    "rust",
                },
                callback = function()
                    pcall(vim.treesitter.start)
                end,
            })
        end,
    },
}
