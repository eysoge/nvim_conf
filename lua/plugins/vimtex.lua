return {
    "lervag/vimtex",
    ft = "tex",
    init = function()
        vim.g.vimtex_version_check = false
        vim.g.vimtex_view_method = "general"
        vim.g.vimtex_view_viewer = "xdg-open"
        vim.g.vimtex_compiler_latexmk_engines = {
            _ = "-lualatex",
        }

        vim.g.vimtex_compiler_latexmk = {
            executable = "latexmk",
            options = {
                "-lualatex",
                "-interaction=nonstopmode",
                "-synctex=1",
            },
        }

        -- VimTeX の表内インデント
        vim.g.vimtex_indent_on_ampersands = 0

        -- TeX ファイルのインデントをスペース2個に統一
        vim.api.nvim_create_autocmd("FileType", {
            pattern = { "tex", "plaintex" },
            callback = function()
                vim.opt_local.expandtab = true
                vim.opt_local.tabstop = 2
                vim.opt_local.shiftwidth = 2
                vim.opt_local.softtabstop = 2
            end,
        })
    end,
}
