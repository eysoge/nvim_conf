return {
    "goolord/alpha-nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },

    config = function()
        local alpha = require("alpha")

        local dashboards = {
            main = require("alpha.themes.dashboard"), -- main value holder for setup
            default = {},
            config_dir = {},
            blank_buf = {},
        }
        dashboards.default = vim.deepcopy(dashboards.main)
        dashboards.config_dir = vim.deepcopy(dashboards.main)
        dashboards.blank_buf = vim.deepcopy(dashboards.main)

        ----------------------------------------------------------------------------------------------------
        --- utils
        ----------------------------------------------------------------------------------------------------
        local utils = {}

        utils.set = function(dashboard)
            dashboards.main.section.header.val = dashboard.section.header.val
            dashboards.main.section.buttons.val = dashboard.section.buttons.val
            dashboards.main.section.footer.val = dashboard.section.footer.val
        end

        utils.is_in_config_dir = function()
            return vim.fs.normalize(vim.fn.getcwd()) == vim.fs.normalize(vim.fn.stdpath("config"))
        end
        utils.is_original_pwd = function()
            return vim.fs.normalize(vim.g.original_pwd) == vim.fs.normalize(vim.fn.getcwd())
        end
        utils.original_pwd_is_config_dir = function()
            return vim.fs.normalize(vim.g.original_pwd) == vim.fs.normalize(vim.fn.stdpath("config"))
        end

        utils.open_config = function()
            vim.cmd("cd " .. vim.fn.stdpath("config"))
            vim.notify("You are now in:" .. vim.fn.getcwd(), vim.log.levels.INFO, {
                title = "alpha.nvim",
                timeout = 500, -- ms
            })
            utils.set(dashboards.config_dir)
            pcall(vim.cmd.AlphaRemap)
            pcall(vim.cmd.AlphaRedraw)
        end
        utils.exit_config = function()
            vim.cmd("cd " .. vim.g.original_pwd)
            vim.notify("You are now in:" .. vim.fn.getcwd(), vim.log.levels.INFO, {
                title = "alpha.nvim",
                timeout = 500, -- ms
            })
            utils.set(dashboards.default)
            pcall(vim.cmd.AlphaRemap)
            pcall(vim.cmd.AlphaRedraw)
        end

        utils.set_buttons = function(keys, buttons, dashboard)
            local buttons_val = {}
            for _, key in pairs(keys) do
                local val = buttons[key]
                if type(val) == "function" then
                    val = val()
                end
                if val ~= nil then
                    table.insert(buttons_val, dashboard.button(val[1], val[2], val[3]))
                end
            end

            dashboard.section.buttons.val = buttons_val

            -- return buttons_val
        end

        ----------------------------------------------------------------------------------------------------
        --- define dashboards
        ----------------------------------------------------------------------------------------------------
        ---------- header ----------
        dashboards.default.section.header.val = {
            [[                                                                       ]],
            [[                                                                       ]],
            [[                                                                       ]],
            [[                                                                       ]],
            [[                                                                     ]],
            [[       ████ ██████           █████      ██                     ]],
            [[      ███████████             █████                             ]],
            [[      █████████ ███████████████████ ███   ███████████   ]],
            [[     █████████  ███    █████████████ █████ ██████████████   ]],
            [[    █████████ ██████████ █████████ █████ █████ ████ █████   ]],
            [[  ███████████ ███    ███ █████████ █████ █████ ████ █████  ]],
            [[ ██████  █████████████████████ ████ █████ █████ ████ ██████ ]],
            [[                                                                       ]],
            [[                                                                       ]],
            [[                                                                       ]],
        }

        dashboards.config_dir.section.header.val = {
            [[                                               ]],
            [[                                               ]],
            [[                                               ]],
            [[                                               ]],
            [[                                               ]],
            [[                                               ]],
            [[ ██████╗ ██████╗ ███╗   ██╗███████╗██╗ ██████╗ ]],
            [[██╔════╝██╔═══██╗████╗  ██║██╔════╝██║██╔════╝ ]],
            [[██║     ██║   ██║██╔██╗ ██║█████╗  ██║██║  ███╗]],
            [[██║     ██║   ██║██║╚██╗██║██╔══╝  ██║██║   ██║]],
            [[╚██████╗╚██████╔╝██║ ╚████║██║     ██║╚██████╔╝]],
            [[ ╚═════╝ ╚═════╝ ╚═╝  ╚═══╝╚═╝     ╚═╝ ╚═════╝ ]],
            [[                                               ]],
            [[                                               ]],
            [[                                               ]],
        }

        dashboards.blank_buf.section.header.val = { [[]] }

        ---------- buttons ----------
        local keys = { "oil", "find_files", "find_words", "config", "quit", "close" }
        local buttons = {
            oil = { "e", "󰣞  Open Oil", require("oil").open_float },
            find_files = { "f", "󰈞  Find file", "<cmd>Telescope find_files<cr>" },
            find_words = { "g", "󰈬  Find word", "<cmd>Telescope live_grep<cr>" },
            config = nil,
            quit = { "q", "  Quit", "<cmd>qa<cr>" },
            close = nil,
        }

        local default_buttons = vim.deepcopy(buttons)
        local config_dir_buttons = vim.deepcopy(buttons)
        local blank_buf_buttons = vim.deepcopy(buttons)
        default_buttons.config = { "c", "  Configuration", utils.open_config }
        config_dir_buttons.config = function()
            if not utils.original_pwd_is_config_dir() then
                return { "c", "  Exit Configuration", utils.exit_config }
            end
        end
        blank_buf_buttons.quit = nil
        blank_buf_buttons.close = { "q", " Close", "<cmd>q<cr>" }

        utils.set_buttons(keys, default_buttons, dashboards.default)
        utils.set_buttons(keys, config_dir_buttons, dashboards.config_dir)
        utils.set_buttons(keys, blank_buf_buttons, dashboards.blank_buf)

        ---------- fotter ----------
        local plugin_infos = {
            type = "text",
            val = {},
            opts = { position = "center", hl = "Comment" },
        }
        dashboards.default.section.footer = plugin_infos
        dashboards.config_dir.section.footer = plugin_infos
        dashboards.config_dir.section.footer = { type = "text", val = {} }

        ----------------------------------------------------------------------------------------------------
        --- setup
        ----------------------------------------------------------------------------------------------------
        local layout = function(dashboard)
            return {
                { type = "padding", val = 5 },
                dashboard.section.header,
                { type = "padding", val = 5 },
                dashboard.section.buttons,
                { type = "padding", val = 1 },
                dashboard.section.footer,
            }
        end
        dashboards.default.config.layout = layout(dashboards.default)
        dashboards.config_dir.config.layout = layout(dashboards.config_dir)
        dashboards.blank_buf.config.layout = {
            { type = "padding", val = 0 },
            dashboards.blank_buf.section.buttons,
        }

        if utils.is_in_config_dir() then
            utils.set(dashboards.config_dir)
        else
            utils.set(dashboards.default)
        end

        alpha.setup(dashboards.main.config)

        vim.g.startup = true

        ----------------------------------------------------------------------------------------------------
        --- autocmd
        ----------------------------------------------------------------------------------------------------
        vim.api.nvim_create_autocmd("User", {
            pattern = "LazyVimStarted",
            callback = function()
                local stats = require("lazy").stats()
                local version =
                    string.format(" v%d.%d.%d", vim.version().major, vim.version().minor, vim.version().patch)
                local plugins =
                    string.format(" %d/%d plugins loaded in %.2fms", stats.loaded, stats.count, stats.startuptime)
                local footer = version .. "\t" .. plugins .. "\n"
                dashboards.default.section.footer.val = footer
                dashboards.config_dir.section.footer.val = footer
                if utils.is_in_config_dir() then
                    utils.set(dashboards.config_dir)
                else
                    utils.set(dashboards.default)
                end
                vim.g.startup = false
                pcall(vim.cmd.AlphaRedraw)
            end,
        })

        vim.api.nvim_create_autocmd("BufEnter", {
            callback = function(args)
                local is_floating_window = vim.api.nvim_win_get_config(0).relative ~= ""
                if vim.g.startup or is_floating_window or vim.w.alpha_has_been_called then
                    return
                end

                local buf = args.buf

                local is_toggleterm = (vim.bo[buf].filetype == "toggleterm" or vim.b[buf].toggle_number ~= nil)

                if vim.g.startup or is_floating_window or is_toggleterm then
                    return
                end
                if
                    vim.bo[buf].buftype == ""
                    and vim.api.nvim_buf_get_name(buf) == ""
                    and vim.api.nvim_buf_line_count(buf) == 1
                    and vim.api.nvim_buf_get_lines(buf, 0, 1, false)[1] == ""
                then
                    utils.set(dashboards.blank_buf)
                    pcall(vim.cmd.AlphaRemap)
                    pcall(vim.cmd.Alpha)
                    pcall(vim.cmd("set filetype=blank-alpha"))
                    vim.bo[buf].modified = false
                    vim.w.alpha_has_been_called = true
                end
            end,
        })
    end,
}
