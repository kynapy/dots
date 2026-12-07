return {
    'stevearc/oil.nvim',
    ---@module 'oil'
    ---@type oil.SetupOpts
    opts = {},
    -- Optional dependencies
    dependencies = { { "nvim-mini/mini.icons", opts = {} } },
    -- dependencies = { "nvim-tree/nvim-web-devicons" }, -- use if you prefer nvim-web-devicons
    -- Lazy loading is not recommended because it is very tricky to make it work correctly in all situations.
    lazy = false,
    config = function()
        require("oil").setup({
            float = {
                border = "rounded",

                -- Optional: cap the size so it acts more like a compact top-left popup
                max_width = 0.4,  -- 40% of screen width (or use an integer like 50)
                max_height = 0.6, -- 60% of screen height (or use an integer like 25)

                -- Override the nvim_open_win config to pin it to the top-left corner
                override = function(conf)
                    conf.row = 1 -- Use 0 for flush top, 1 to leave room for a tabline/padding
                    conf.col = 1 -- Use 0 for flush left, 1 for slight padding
                    return conf
                end,
            },

            vim.keymap.set("n", "<leader>tt", vim.cmd.NvimTreeToggle, { desc = "Tree Toggle" }),
            vim.keymap.set("n", "<leader>oil", function()
                require("oil").toggle_float()
            end, { desc = "Toggle Oil file explorer" })
        })
    end
}
