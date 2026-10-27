return {
    {
        "catppuccin/nvim",
        name = "catppuccin",
        priority = 1000,
        config = function()
            vim.opt.guicursor = {
                "n:block-Cursor",
                "v:block-CursorVisual",
                "c:block-Cursor",
                "i:ver25-Cursor",
            }

            require("catppuccin").setup({
                flavour = "mocha",
                transparent_background = false,

                custom_highlights = function(colors)
                    return {
                        CursorVisual = { bg = colors.mauve },
                        CursorColumn = { bg = "#2a2b3d" },
                    }
                end,
            })
        end,
    },
    {
        "ellisonleao/gruvbox.nvim",
        priority = 1000,
        config = function()
            require("gruvbox").setup({
                overrides = {
                    NotifyBackground = { bg = "#3c3836" },
                    SignColumn = { bg = "#282828" },
                    MarkSignHL = { fg = "#83a598", bg = "#3c3836" }
                },
            })
        end,
    },
    opts = {},
}
