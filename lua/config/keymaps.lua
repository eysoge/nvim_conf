-- save/quit
vim.keymap.set("n", "<leader>w", "<cmd>w<cr>", { noremap = true, silent = true, desc = "save current buffer" })
vim.keymap.set("n", "<leader>q", "<cmd>q<cr>", { noremap = true, silent = true, desc = "close current buffer" })
vim.keymap.set("n", "<leader><leader>w", "<cmd>wa<cr>", { noremap = true, silent = true, desc = "save all buffers" })
vim.keymap.set("n", "<leader><leader>q", "<cmd>qa<cr>", { noremap = true, silent = true, desc = "quit neovim" })
vim.keymap.set("n", "<leader>!", function()
    local choice = vim.fn.confirm("Really quit Neovim?", "&Yes\n&No", 2)
    if choice == 1 then
        vim.cmd("qa!")
    end
end, { desc = "Force quit Neovim" })

-- editing
-- tab char
vim.keymap.set("i", "<S-Tab>", "<C-v><Tab>")
-- custom register aliases
-- paste
vim.keymap.set("n", "<leader>p", '"0p')
vim.keymap.set("n", "<leader>P", '"0P')
-- del
vim.keymap.set("n", "<leader>d", '"dd')
vim.keymap.set("n", "<leader>D", '"dD')
-- change
vim.keymap.set("n", "<leader>c", '"cc')
vim.keymap.set("n", "<leader>C", '"cC')

vim.keymap.set("x", "I", function()
    return vim.fn.mode() == "V" and "<c-v>0I" or "I"
end, { expr = true })

vim.keymap.set("x", "A", function()
    return vim.fn.mode() == "V" and "<c-v>$A" or "A"
end, { expr = true })

-- movement
local function h_line()
    return vim.fn.line("w0") == 1 and 1 or vim.fn.line("w0") + vim.o.scrolloff
end
local function m_line()
    local line = math.floor((vim.fn.line("w0") + vim.fn.line("w$")) / 2)
    return line < h_line() and h_line() or line
end
local function l_line()
    return vim.fn.line("w$") == vim.fn.line("$") and vim.fn.line("$") or vim.fn.line("w$") - vim.o.scrolloff
end
vim.keymap.set("n", "<leader>H", function()
    vim.api.nvim_win_set_cursor(0, { h_line() + math.floor((m_line() - h_line()) * 1 / 2), 0 })
end, { desc = "move to 1/4 of visual line" })
vim.keymap.set("n", "<leader>L", function()
    vim.api.nvim_win_set_cursor(0, { m_line() + math.floor((l_line() - m_line()) * 1 / 2), 0 })
end, { desc = "move to 3/4 of visual line" })

-- clear search
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch\n", { noremap = true, silent = true, desc = "clear search" })

-- escape terminal
vim.keymap.set("t", "<Esc>", "<C-\\><C-n>", { noremap = true, silent = true, desc = "escape terminal" })
