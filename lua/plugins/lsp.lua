return {
    {
        "neovim/nvim-lspconfig",
        config = function()
            local map = vim.keymap.set

            -- Keep lspconfig's ESLint defaults, then add fix-all on save.
            local eslint_default = vim.lsp.config.eslint or {}
            local eslint_on_attach = eslint_default.on_attach

            vim.lsp.config("eslint", vim.tbl_deep_extend("force", eslint_default, {
                on_attach = function(client, bufnr)
                    if eslint_on_attach then
                        eslint_on_attach(client, bufnr)
                    end

                    local group = vim.api.nvim_create_augroup("eslint_fix_" .. bufnr, { clear = true })
                    vim.api.nvim_create_autocmd("BufWritePre", {
                        group = group,
                        buffer = bufnr,
                        command = "silent! LspEslintFixAll",
                    })
                end,
            }))

            vim.lsp.config("sourcekit", {
                filetypes = { "swift" },
            })

            vim.lsp.enable({ 
                "ts_ls", 
                "eslint", 
                "clangd", 
                "rust_analyzer", 
                "sourcekit",
                "gopls",
                "lua_ls",
                "gdscript"
            })

            vim.api.nvim_create_autocmd("LspAttach", {
                callback = function(event)
                    local opts = { buffer = event.buf }

                    map("n", "gd", vim.lsp.buf.definition, vim.tbl_extend("force", opts, { desc = "Go to definition" }))
                    map("n", "gr", vim.lsp.buf.references, vim.tbl_extend("force", opts, { desc = "References" }))
                    map("n", "K", vim.lsp.buf.hover, vim.tbl_extend("force", opts, { desc = "Hover documentation" }))
                    map("n", "<leader>rn", vim.lsp.buf.rename, vim.tbl_extend("force", opts, { desc = "Rename symbol" }))
                    map({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, vim.tbl_extend("force", opts, { desc = "Code action" }))
                    map("n", "<leader>d", vim.diagnostic.open_float, vim.tbl_extend("force", opts, { desc = "Diagnostic" }))
                    map("n", "]d", function()
                        vim.diagnostic.jump({ count = 1 })
                    end, vim.tbl_extend("force", opts, { desc = "Next diagnostic" }))
                    map("n", "[d", function()
                        vim.diagnostic.jump({ count = -1 })
                    end, vim.tbl_extend("force", opts, { desc = "Previous diagnostic" }))
                end,
            })

            vim.diagnostic.config({
                underline = true,
                signs = true,
                virtual_text = true,
                severity_sort = true,
                float = { border = "rounded" },
            })
        end,
    },
}
