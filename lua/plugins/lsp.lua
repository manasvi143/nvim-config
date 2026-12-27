
return {
    {
        "neovim/nvim-lspconfig",

        dependencies = {
            "hrsh7th/nvim-cmp",
            "hrsh7th/cmp-nvim-lsp",
        },

        config = function()
            -- Completion capabilities for clangd
            local capabilities =
                require("cmp_nvim_lsp").default_capabilities()

            -- Configure clangd
            vim.lsp.config("clangd", {
                capabilities = capabilities,
            })

            -- Enable clangd
            vim.lsp.enable("clangd")
        end,
    },
}

