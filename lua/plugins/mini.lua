return {
    'nvim-mini/mini.nvim',
    version = false,
    config = function()
        local statusline = require("mini.statusline")
        statusline.setup({
            use_icons = vim.g.have_nerd_font,
        })
        ---@diagnostic disable-next-line: duplicate-set-field
        statusline.section_filename = function()
            local name = vim.fn.expand('%:.')
            local modified = vim.bo.modified and ' [+]' or ''
            return name .. modified
        end
        ---@diagnostic disable-next-line: duplicate-set-field
        statusline.section_location = function()
            return '%3p%% %2l:%-2v'
        end

        -- Just like which-key
        local miniclue = require('mini.clue')
        miniclue.setup({
            triggers = {
                -- Leader triggers
                { mode = 'n', keys = '<Leader>' },
                { mode = 'x', keys = '<Leader>' },

                -- Built-in completion
                { mode = 'i', keys = '<C-x>' },

                -- `g` key
                { mode = 'n', keys = 'g' },
                { mode = 'x', keys = 'g' },

                -- Marks
                { mode = 'n', keys = "'" },
                { mode = 'n', keys = '`' },
                { mode = 'x', keys = "'" },
                { mode = 'x', keys = '`' },

                -- Registers
                { mode = 'n', keys = '"' },
                { mode = 'x', keys = '"' },
                { mode = 'i', keys = '<C-r>' },
                { mode = 'c', keys = '<C-r>' },

                -- Window commands
                { mode = 'n', keys = '<C-w>' },

                -- `z` key
                { mode = 'n', keys = 'z' },
                { mode = 'x', keys = 'z' },
            },

            clues = {
                -- Enhance this by adding descriptions for <Leader> mapping groups
                miniclue.gen_clues.builtin_completion(),
                miniclue.gen_clues.g(),
                miniclue.gen_clues.marks(),
                miniclue.gen_clues.registers(),
                miniclue.gen_clues.windows(),
                miniclue.gen_clues.z(),
            },

            window = {
                delay = 500,
            }
        })

        -- Autopairs quotation marks and parentheses
        require("mini.pairs").setup()

        -- Icons
        require('mini.icons').setup()

        -- If I want space between the brackets and the letter I have to put open brackets, otherwise closed brackets.
        require('mini.surround').setup()
        -- Improve textobjects (eg: "vif" selects the contents of a function)
        require('mini.ai').setup()
        -- Highlight word under cursor
        require('mini.cursorword').setup()
        -- Show buffer as tabs
        require('mini.tabline').setup()

        -- Color support
        local hipatterns = require('mini.hipatterns')
        hipatterns.setup({
            highlighters = {
                -- Highlight standalone 'FIXME', 'HACK', 'TODO', 'NOTE'
                fixme = { pattern = '%f[%w]()FIXME()%f[%W]', group = 'MiniHipatternsFixme' },
                hack  = { pattern = '%f[%w]()HACK()%f[%W]',  group = 'MiniHipatternsHack'  },
                todo  = { pattern = '%f[%w]()TODO()%f[%W]',  group = 'MiniHipatternsTodo'  },
                note  = { pattern = '%f[%w]()NOTE()%f[%W]',  group = 'MiniHipatternsNote'  },

                -- Highlight hex color strings (`#rrggbb`) using that color
                hex_color = hipatterns.gen_highlighter.hex_color(),
            },
        })
    end,
}
