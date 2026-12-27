return {
    {
        "nvim-telescope/telescope.nvim",
        dependencies = {
            "nvim-lua/plenary.nvim",
            "nvim-tree/nvim-web-devicons",
            "nvim-telescope/telescope-file-browser.nvim",
        },
        opts = {
            defaults = {
                borderchars = { "─", "│", "─", "│", "┌", "┐", "┘", "└" },
                layout_config = {
                    prompt_position = "top",
                },
                results_title = false,
                sorting_strategy = "ascending",
            },
            extensions = {
                file_browser = {
                    create_from_prompt = false,
                    display_stat = false,
                    dir_icon = "󰉋",
                    git_status = false,
                    grouped = true,
                    hide_parent_dir = true,
                    hidden = true,
                    select_buffer = true,
                    quiet = true,
                },
            },
            pickers = {
                find_files = {
                    file_ignore_patterns = {
                        ".git",
                        "node_modules",
                        "vendor",
                    },
                    hidden = true,
                    no_ignore = true,
                },
                live_grep = {
                    additional_args = {
                        "--hidden",
                    },
                    file_ignore_patterns = {
                        ".git",
                        "node_modules",
                        "vendor",
                    },
                },
            },
        },
        config = function(_, opts)
            local actions = require("telescope.actions")
            opts = vim.tbl_deep_extend("force", opts, {
                defaults = {
                    mappings = {
                        i = {
                            ["<Esc>"] = actions.close,
                        },
                    }
                },
            })
            local telescope = require("telescope")
            telescope.setup(opts)
            telescope.load_extension("file_browser")
            local builtin = require("telescope.builtin")
            vim.keymap.set("n", "<leader>fa", builtin.builtin)
            vim.keymap.set("n", "<leader>ff", builtin.find_files)
            vim.keymap.set("n", "<leader>fe", function()
                telescope.extensions.file_browser.file_browser({
                    cwd = vim.fn.resolve(vim.fn.expand("%:p:h")),
                })
            end)
            vim.keymap.set("n", "<leader>fg", builtin.live_grep)
            vim.keymap.set("n", "<leader>fb", builtin.buffers)
            vim.keymap.set("n", "<leader>fh", builtin.help_tags)
        end,
    },
    {
        "nvim-telescope/telescope-fzf-native.nvim",
        build = "make",
        config = function()
            local telescope = require("telescope")
            telescope.load_extension("fzf")
        end,
        enabled = vim.fn.executable("make") == 1,
    },
}
