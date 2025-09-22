--Gitsigns
return {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPre", "BufNewFile" },
    opts = {
        preview_config = { border = "rounded" },
        on_attach = function(bufnr)
            local gs = require("gitsigns")
            local map = function(mode, lhs, rhs, desc)
                vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc })
            end
            map("n", "]h", gs.next_hunk, "Next hunk")
            map("n", "[h", gs.prev_hunk, "Prev hunk")
            map ({ "n", "v" }, "<leader>gh", gs.stage_hunk, "Stage hunk")
            map ({ "n", "v" }, "<leader>gr", gs.reset_hunk, "Reset hunk")
            map("n", "<leader>gp", gs.preview_hunk, "Preview hunk")
            map("n", "<leader>gB", gs.toggle_current_line_blame, "Toggle blame")
        end,
    },
    config = function(_, opts)
        vim.opt.signcolumn = "yes"
        require("gitsigns").setup(opts)
    end,
}
