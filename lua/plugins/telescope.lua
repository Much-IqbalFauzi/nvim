return {
    {
        "nvim-telescope/telescope.nvim",
        version = "*",
        dependencies = {
            "nvim-lua/plenary.nvim",
            {
                "nvim-telescope/telescope-fzf-native.nvim",
                build = "make",
            },
        },
        config = function()
            local telescope = require("telescope")
            local builtin = require("telescope.builtin")
            local map = vim.keymap.set

            local function project_root()
                local root = vim.fs.root(0, {
                    ".git",
                    "go.work",
                    "go.mod",
                    "package.json",
                    "pnpm-workspace.yaml",
                    "yarn.lock",
                    "CMakeLists.txt",
                    "global.json",
                    "Directory.Build.props",
                })
                return root or vim.fn.getcwd()
            end

            telescope.setup({
                defaults = {
                    prompt_prefix = "  ",
                    selection_caret = "› ",
                    get_status_text = function(picker, opts)
                        local processed = picker.stats.processed or 0
                        local filtered = picker.stats.filtered or 0
                        local matches = processed - filtered
                        local loading = opts and not opts.completed
                        local indicator = loading and "⟳ searching" or "✓"

                        if processed == 0 then
                            return indicator
                        end

                        return string.format("%s %d/%d", indicator, matches, processed)
                    end,
                    sorting_strategy = "ascending",
                    layout_strategy = "horizontal",
                    layout_config = {
                        horizontal = {
                            prompt_position = "top",
                            width = 0.90,
                            height = 0.85,
                            preview_width = 0.55,
                        },
                    },
                },
            })

            pcall(telescope.load_extension, "fzf")

            map("n", "<leader>ff", function()
                builtin.find_files({ cwd = project_root(), hidden = true })
            end, { desc = "Find files" })

            -- Normal ripgrep regex search.
            map("n", "<leader>fg", function()
                builtin.live_grep({ cwd = project_root() })
            end, { desc = "Live grep (regex)" })

            -- Literal/fixed-string search: useful for code like batch(( or foo.bar().
            map("n", "<leader>fG", function()
                builtin.live_grep({
                    cwd = project_root(),
                    additional_args = function()
                        return { "--fixed-strings" }
                    end,
                })
            end, { desc = "Live grep (literal)" })

            map("n", "<leader>fw", function()
                builtin.grep_string({ cwd = project_root() })
            end, { desc = "Search word under cursor" })

            map("n", "<leader>fp", function()
                builtin.git_files({ show_untracked = true })
            end, { desc = "Find Git files" })

            map("n", "<leader>fb", builtin.buffers, { desc = "Buffers" })
            map("n", "<leader>fh", builtin.help_tags, { desc = "Help" })
            map("n", "<leader>fr", builtin.oldfiles, { desc = "Recent files" })
        end,
    },
}
