return {
    {
        "nvim-lualine/lualine.nvim",
        dependencies = { "nvim-tree/nvim-web-devicons" },
        config = function()
            local mode_labels = {
                NORMAL = "● NORMAL",
                INSERT = "◆ INSERT",
                VISUAL = "▲ VISUAL",
                ["V-LINE"] = "━ V-LINE",
                ["V-BLOCK"] = "▦ V-BLOCK",
                COMMAND = "› COMMAND",
                REPLACE = "↻ REPLACE",
                TERMINAL = " TERMINAL",
            }

            require("lualine").setup({
                options = {
                    theme = "auto",
                    icons_enabled = true,
                    component_separators = "",
                    section_separators = { left = "", right = "" },
                    globalstatus = true,
                    always_divide_middle = true,
                    disabled_filetypes = {
                        statusline = { "neo-tree" },
                    },
                    refresh = {
                        statusline = 200,
                    },
                },
                sections = {
                    lualine_a = {
                        {
                            "mode",
                            fmt = function(str)
                                return mode_labels[str] or str
                            end,
                        },
                    },
                    lualine_b = {
                        { "branch", icon = "" },
                        {
                            "diff",
                            symbols = { added = "+", modified = "~", removed = "-" },
                        },
                    },
                    lualine_c = {
                        {
                            "filename",
                            path = 1,
                            symbols = {
                                modified = " ●",
                                readonly = " ",
                                unnamed = "[No Name]",
                                newfile = " +",
                            },
                        },
                    },
                    lualine_x = {
                        {
                            "lsp_status",
                            icon = "λ",
                            symbols = {
                                spinner = { "⠋", "⠙", "⠹", "⠸", "⠼", "⠴", "⠦", "⠧", "⠇", "⠏" },
                                done = "✓",
                                separator = ", ",
                            },
                        },
                        {
                            "diagnostics",
                            symbols = { error = "E ", warn = "W ", info = "I ", hint = "H " },
                        },
                        "filetype",
                    },
                    lualine_y = { "progress" },
                    lualine_z = { "location" },
                },
            })
        end,
    },
}
