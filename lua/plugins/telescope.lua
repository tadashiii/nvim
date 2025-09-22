--Telescope
return {
    "nvim-telescope/telescope.nvim",
    cmd = "Telescope",
    dependencies = {
        "nvim-lua/plenary.nvim",
        { "nvim-telescope/telescope-fzf-native.nvim", build = "make",
            cond = function() return vim.fn.executable("make") == 1 end },
    },
    keys = {
        { "<leader>ff", function() require("telescope.builtin").find_files() end, desc = "Find files" },
        { "<leader>fg", function() require("telescope.builtin").live_grep() end, desc = "Grep project" },
        { "<leader>fb", function() require("telescope.builtin").buffers() end, desc = "Buffers" },
        { "<leader>fh", function() require("telescope.builtin").help_tags() end, desc = "Help tags" },
    },
    opts = function()
        local actions = require("telescope.actions")
        return {
            defaults = {
                mappings = { i = { ["<Esc>"] = actions.close } },
                layout_config = { prompt_position = "top" },
                sorting_strategy = "ascending",
            },
            pickers = { find_files = { hidden = true } },
        }
    end,
    config = function(_, opts)
        local telescope = require("telescope")
        telescope.setup(opts)
        pcall(telescope.load_extension, "fzf")
    end,
}
