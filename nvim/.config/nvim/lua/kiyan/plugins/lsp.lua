return {
    {
        "mason-org/mason-lspconfig.nvim",
        opts = {
            ensure_installed = {
                -- LSPs
                "lua_ls",
                "ts_ls",
                "pyright",
                "rust_analyzer",
                "gopls",
                "bashls",
                "jsonls",
            },
        },
        dependencies = {
            { "mason-org/mason.nvim", opts = {} },
            "neovim/nvim-lspconfig",
        },
    },
    {
        "hrsh7th/cmp-nvim-lsp",
        event = { "BufReadPre", "BufNewFile" },
    },
    {
        "folke/lazydev.nvim",
        opts = {},
    },
}
