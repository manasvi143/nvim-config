
return {
    {
        "hrsh7th/nvim-cmp",

        dependencies = {
            "hrsh7th/cmp-nvim-lsp",
        },

        config = function()
            local cmp = require("cmp")

            cmp.setup({

                -- Disable automatic suggestions
                completion = {
                    autocomplete = false,
                },

                -- Don't automatically select suggestions
                preselect = cmp.PreselectMode.None,

                -- Keyboard configuration
                mapping = cmp.mapping.preset.insert({

                    -- Manually open completion
                    ["<C-Space>"] = cmp.mapping.complete(),

                    -- Navigate suggestions
                    ["<Down>"] = cmp.mapping.select_next_item(),
                    ["<Up>"] = cmp.mapping.select_prev_item(),

                    -- Alternative navigation
                    ["<C-n>"] = cmp.mapping.select_next_item(),
                    ["<C-p>"] = cmp.mapping.select_prev_item(),

                    -- Accept suggestion and close popup
                    ["<CR>"] = cmp.mapping.confirm({
                        select = false,
                    }),

                    -- Close popup without accepting
                    ["<C-e>"] = cmp.mapping.abort(),
                }),

                -- Completion sources
                sources = cmp.config.sources({
                    { name = "nvim_lsp" },
                }),
            })
        end,
    },
}

