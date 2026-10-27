return {
    {
        "atusy/budouxify.nvim",
        dependencies = { "atusy/budoux.lua" },
        enabled = true,
        config = function()
            vim.keymap.set("n", "W", function()
                local pos = require("budouxify.motion").find_forward({
                    head = true,
                })
                if pos then
                    vim.api.nvim_win_set_cursor(0, { pos.row, pos.col })
                end
            end)
            vim.keymap.set("n", "E", function()
                local pos = require("budouxify.motion").find_forward({
                    head = false,
                })
                if pos then
                    vim.api.nvim_win_set_cursor(0, { pos.row, pos.col })
                end
            end)
            vim.keymap.set("n", "B", function()
                local pos = require("budouxify.motion").find_backward({
                    head = true,
                })
                if pos then
                    vim.api.nvim_win_set_cursor(0, { pos.row, pos.col })
                end
            end)
            vim.keymap.set("n", "gE", function()
                local pos = require("budouxify.motion").find_backward({
                    head = false,
                })
                if pos then
                    vim.api.nvim_win_set_cursor(0, { pos.row, pos.col })
                end
            end)
        end,
    },
    {
        "s-show/extend_word_motion.nvim",
        opts = {},
        dependencies = {
            "sirasagi62/tinysegmenter.nvim",
        },
    },
}
