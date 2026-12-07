return {
    "stevearc/oil.nvim",
    ---@module 'oil'
    ---@type oil.SetupOpts
    opts = {
        float = {
            border = "rounded",
            max_width = 0.4,
            max_height = 0.6,
            override = function(conf)
                conf.row = 1
                conf.col = 1
                return conf
            end,
        },
    },
    -- Optional dependencies
    dependencies = { { "nvim-mini/mini.icons", opts = {} } },
    -- dependencies = { "nvim-tree/nvim-web-devicons" }, -- use if you prefer nvim-web-devicons
    -- Lazy loading is not recommended because it is very tricky to make it work correctly in all situations.
    lazy = false,
    keys = {
        {
            "<leader>tt",
            function()
                require("oil").toggle_float()
            end,
            desc = "Toggle Oil file explorer",
        },
    },
    config = function(_, opts)
        require("oil").setup(opts)
        vim.api.nvim_create_autocmd("FileType", {
            pattern = "oil",
            callback = function()
                vim.keymap.set("n", "<Esc>", "<cmd>close<cr>", {
                    buffer = true,
                    desc = "Close Oil window",
                })
            end,
        })
    end,
}
