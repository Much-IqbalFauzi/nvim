return {
    {
        "lewis6991/gitsigns.nvim",
        event = { "BufReadPre", "BufNewFile" },
        opts = {
            signs = {
                add = { text = "┃" },
                change = { text = "┃" },
                delete = { text = "_" },
                topdelete = { text = "‾" },
                changedelete = { text = "~" },
                untracked = { text = "┆" },
            },
            signs_staged = {
                add = { text = "▎" },
                change = { text = "▎" },
                delete = { text = "▁" },
                topdelete = { text = "▔" },
                changedelete = { text = "≈" },
                untracked = { text = "┊" },
            },
            signs_staged_enable = true,
            signcolumn = true,
            numhl = false,
            linehl = false,
            word_diff = true,

            current_line_blame = true,
            current_line_blame_opts = {
                virt_text = true,
                virt_text_pos = "eol",
                delay = 400,
                ignore_whitespace = false,
            },
            current_line_blame_formatter = "  <author> • <author_time:%Y-%m-%d> • <summary>",

            on_attach = function(bufnr)
                local gs = require("gitsigns")
                local function bmap(mode, lhs, rhs, desc)
                    vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc })
                end

                bmap("n", "<leader>gb", function()
                    gs.blame_line({ full = true })
                end, "Git blame line")
                bmap("n", "<leader>gB", gs.toggle_current_line_blame, "Toggle Git blame")
                bmap("n", "]h", function()
                    gs.nav_hunk("next")
                end, "Next Git hunk")
                bmap("n", "[h", function()
                    gs.nav_hunk("prev")
                end, "Previous Git hunk")
                bmap("n", "<leader>gp", gs.preview_hunk, "Preview Git hunk")
                bmap("n", "<leader>gd", gs.diffthis, "Git diff")
                bmap("n", "<leader>gs", gs.stage_hunk, "Stage Git hunk")
                bmap("n", "<leader>gr", gs.reset_hunk, "Reset Git hunk")
            end,
        },
    },
}
