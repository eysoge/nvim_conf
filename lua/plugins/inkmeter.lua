return {
    dir = "/home/ergodic/.config/nvim-plugins/inkmeter.nvim/",
    config = function()
        require("inkmeter").setup({})
        vim.keymap.set("n", "<leader>cc", function()
            print(require("inkmeter").count())
        end)
    end,
}
