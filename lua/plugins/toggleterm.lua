return {
    "akinsho/toggleterm.nvim",
    version = "*",
    config = function()
        require("toggleterm").setup({
            -- open_mapping = [[<leader>t]],
            use_libuv_file_watcher = true,
            size = 13,
            direction = "float",
            float_opts = {
                border = "curved",
                title_pos = "left",
            },
        })

        vim.keymap.set("n", "<leader>t", "<cmd>ToggleTerm<cr>")
        vim.api.nvim_create_autocmd("TermOpen", {
            callback = function(args)
                vim.keymap.set("n", "q", "<cmd>q<CR>", { buffer = args.buf, silent = true })
            end,
        })

        local Terminal = require("toggleterm.terminal").Terminal
        local lazygit = Terminal:new({ cmd = "lazygit", hidden = true })
        vim.keymap.set("n", "<leader>g", function()
            local git_root = vim.fs.root(0, ".git")

            if not git_root then
                vim.notify("Not inside a git repository", vim.log.levels.INFO)
                return
            end
            lazygit:toggle()
            vim.cmd("startinsert")
        end, { noremap = true, silent = true })
    end,
}
