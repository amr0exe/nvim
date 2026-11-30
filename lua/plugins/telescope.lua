return {
    {
        'nvim-telescope/telescope.nvim',
        version = '*',
        cmd = 'Telescope',
        keys = {
            { "<space>h", function() require('telescope.builtin').help_tags() end, desc = "Help tags" },
            { "<space>f", function() require('telescope.builtin').find_files() end, desc = "Find files" },
            { "<space>p", function() require('telescope.builtin').buffers() end, desc = "Buffers" },
            { "<space>g", function() require('telescope.builtin').live_grep() end, desc = "Live grep" },
            { "<space>sm", function() require('telescope.builtin').marks() end, desc = "Marks" },
            { "<space>th", function() require('telescope.builtin').colorscheme() end, desc = "Colorscheme" },
            { "<space>en", function() require('telescope.builtin').find_files { cwd = vim.fn.stdpath('config') } end, desc = "Find config files" },
        },
        dependencies = {
            'nvim-lua/plenary.nvim',
            { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
        },

        config = function()
            require('telescope').setup {
                defaults = {
                    file_ignore_patterns = {
                        "node_modules",
                        "^.git/",
                    }
                },
                pickers = {
                    find_files = {
                        theme = "ivy"
                    },
                    buffers = {
                        theme = "ivy"
                    },
                    live_grep = {
                        theme = "ivy"
                    },
                    help_tags = {
                        theme = "ivy"
                    },
                    marks = {
                        theme = "dropdown"
                    },
                    colorscheme = {
                        theme = "dropdown"
                    },
                },
                extensions = {
                    fzf = {}
                }
            }

            require('telescope').load_extension('fzf')
        end
    }
}
