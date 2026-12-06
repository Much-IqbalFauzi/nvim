return {
    {
        "stevearc/conform.nvim",
        opts = {
            formatters_by_ft = {
                c = { "clang_format" },
                cpp = { "clang_format" },
                swift = { "swift" },
                go = { "goimports" },
            },
            format_on_save = function(bufnr)
                local ft = vim.bo[bufnr].filetype
                if ft == "javascript"
                    or ft == "javascriptreact"
                    or ft == "typescript"
                    or ft == "typescriptreact" then
                    return
                end

                return {
                    timeout_ms = 1000,
                    lsp_format = "fallback",
                }
            end,
        },
        config = function(_, opts)
            local conform = require("conform")
            conform.setup(opts)

            vim.keymap.set("n", "<leader>cf", function()
                local eslint = vim.lsp.get_clients({ bufnr = 0, name = "eslint" })
                if #eslint > 0 then
                    vim.cmd("silent! LspEslintFixAll")
                    return
                end

                conform.format({ async = true, lsp_format = "fallback" })
            end, { desc = "Format / ESLint fix" })
        end,
    },
}
