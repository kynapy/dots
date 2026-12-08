return {
    "folke/noice.nvim",
    event = "VeryLazy",
    dependencies = {
        "MunifTanjim/nui.nvim",
    },
    opts = {
        cmdline = {
            enabled = true,
            view = "cmdline_popup", -- floating popup in the center
        },
        messages = { enabled = false }, -- keep default bottom messages
        popupmenu = { enabled = false }, -- keep default completion menu
        notify = { enabled = false }, -- disable nvim-notify integration
        lsp = {
            progress = { enabled = false },
            hover = { enabled = false },
            signature = { enabled = false },
        },
        views = {
            cmdline_popup = {
                position = {
                    row = "90%", -- moves the floating box near the bottom
                    col = "50%",
                },
            },
        },
    },
}
