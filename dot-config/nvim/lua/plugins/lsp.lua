return {
    {
        "j-hui/fidget.nvim",
        event = "LspAttach",
        opts = {}
    },
    {
        "chrisgrieser/nvim-lsp-endhints",
        event = "LspAttach",
        opts = {
            icons = {
                type = "󰜁 ",
                parameter = "󰏪 ",
                offspec = " ", -- hint kind not defined in official LSP spec
                unknown = " ", -- hint kind is nil
            },
            label = {
                truncateAtChars = 20,
                padding = 1,
                marginLeft = 0,
                sameKindSeparator = ", ",
            },
            extmark = {
                priority = 50,
            },
            autoEnableHints = true,
        },
    },
    -- mason lsp install manager
    "mason-org/mason.nvim",
    {
        "WhoIsSethDaniel/mason-tool-installer.nvim",
        dependencies = { "mason-org/mason.nvim" },
    },
    "neovim/nvim-lspconfig",
    "mfussenegger/nvim-lint",
    {
        "pmizio/typescript-tools.nvim",
        dependencies = { "nvim-lua/plenary.nvim", "neovim/nvim-lspconfig" },
        opts = {},
        config = function()
            require("typescript-tools").setup({
                on_attach = function(client, bufnr)
                    client.server_capabilities.documentFormattingProvider = false
                    client.server_capabilities.documentRangeFormattingProvider = false
                end,
                settings = {
                    jsx_close_tag = {
                        enable = true,
                        filetypes = { "javascriptreact", "typescriptreact" },
                    },
                },
            })
        end,
    }
}
