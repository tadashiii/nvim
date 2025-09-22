--UI.lua


return {
    --Theme
    {
        "folke/tokyonight.nvim",
        lazy = false,
        priority = 1000,
        config = function()
            vim.cmd("colorscheme tokyonight-moon")--this line for different flavors
            vim.opt.fillchars:append({ eob = " "})
            --Transparency overrides
            vim.api.nvim_set_hl(0, "Normal",        {bg = "none"})
            vim.api.nvim_set_hl(0, "NormalNC",      {bg = "none"})
            vim.api.nvim_set_hl(0, "EndOfBuffer",      {bg = "none"})
            vim.api.nvim_set_hl(0, "NonText",       {bg = "none"})
            vim.api.nvim_set_hl(0, "SignColumn",    {bg = "none"})
            vim.api.nvim_set_hl(0, "VertSplit",     {bg = "none"})
            -- Make Telescope windows transparent
            vim.api.nvim_set_hl(0, "TelescopeNormal", { bg = "none" })
            vim.api.nvim_set_hl(0, "TelescopeBorder", { bg = "none" })
            vim.api.nvim_set_hl(0, "TelescopePromptNormal", { bg = "none" })
            vim.api.nvim_set_hl(0, "TelescopePromptBorder", { bg = "none" })
            vim.api.nvim_set_hl(0, "TelescopeResultsNormal", { bg = "none" })
            vim.api.nvim_set_hl(0, "TelescopeResultsBorder", { bg = "none" })
            vim.api.nvim_set_hl(0, "TelescopePreviewNormal", { bg = "none" })
            vim.api.nvim_set_hl(0, "TelescopePreviewBorder", { bg = "none" })

        end,
    },

    --Status Line
    {
        "nvim-lualine/lualine.nvim",
        event = "VeryLazy",
        dependencies = { "nvim-tree/nvim-web-devicons" },
        opts = {
            options = { theme = "auto", globalstatus = true, section_separators = "", component_separators = ""},
            sections = {
                lualine_a = { "mode" },
                lualine_b = { "branch", "diff" },
                lualine_c = { { "filename", path = 1 } },
                lualine_x = { "encoding", "filetype" },
                lualine_y = { "progress" },
                lualine_z = { "location" },
            },
        },
        config = function(_, opts) require("lualine").setup(opts) end,
    },

    --Icons
    {
        { "nvim-tree/nvim-web-devicons", lazy = true },
    }
}
