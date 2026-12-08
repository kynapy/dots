vim.api.nvim_create_autocmd("LspAttach", {
    group = vim.api.nvim_create_augroup("kiyan-lsp-keymaps", { clear = true }),
    callback = function(ev)
        local opts = { buffer = ev.buf, silent = true }
        local builtin = require("telescope.builtin")

        vim.keymap.set("n", "gd", function()
            builtin.lsp_definitions()
        end, vim.tbl_extend("force", opts, { desc = "LSP: Definitions" }))
        vim.keymap.set("n", "gr", function()
            builtin.lsp_references()
        end, vim.tbl_extend("force", opts, { desc = "LSP: References" }))
        vim.keymap.set("n", "gi", function()
            builtin.lsp_implementations()
        end, vim.tbl_extend("force", opts, { desc = "LSP: Implementations" }))
        vim.keymap.set("n", "gy", function()
            builtin.lsp_type_definitions()
        end, vim.tbl_extend("force", opts, { desc = "LSP: Type Definitions" }))
        -- optional: document/workspace symbols
        vim.keymap.set("n", "<leader>ds", function()
            builtin.lsp_document_symbols()
        end, vim.tbl_extend("force", opts, { desc = "LSP: Document Symbols" }))
        vim.keymap.set("n", "<leader>ws", function()
            builtin.lsp_workspace_symbols()
        end, vim.tbl_extend("force", opts, { desc = "LSP: Workspace Symbols" }))

        vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
        vim.keymap.set("n", "<C-k>", vim.lsp.buf.signature_help, opts)
        vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
        -- optional: code actions as a picker
        vim.keymap.set("n", "<leader>ca", function()
            builtin.lsp_code_actions()
        end, vim.tbl_extend("force", opts, { desc = "LSP: Code Actions" }))
    end,
})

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
