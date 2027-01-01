return {
    {
        "nvim-neorg/neorg",
        lazy = false, -- Disable lazy loading as some `lazy.nvim` distributions set `lazy = true` by default
        version = "*", -- Pin Neorg to the latest stable release
        config = function()
            require("neorg").setup {
                load = {
                    ["core.defaults"] = {},
                    ["core.keybinds"] = {
                        config = {
                            default_keybinds = false,
                        }
                    },
                    ["core.completion"] = {
                        config = {
                            engine = "nvim-cmp",
                            name = "neorg",
                        },
                    },
                    ["core.qol.todo_items"] = {},
                    ["core.integrations.nvim-cmp"] = {},
                    ["core.concealer"] = {},
                    ["core.esupports.hop"] = {},
                    ["core.export"] = {},
                    ["core.export.html"] = {},
                    ["core.dirman"] = {
                        config = {
                            workspaces = {
                                notes = "~/notes",
                            },
                            default_workspace = "notes",
                        },
                    },
                },
            }
            vim.wo.foldlevel = 99
            vim.wo.conceallevel = 2
        end,
    },
}
