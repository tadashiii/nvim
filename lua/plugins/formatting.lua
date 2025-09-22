--Conform formats code by file type
return {
    "stevearc/conform.nvim",
    event = { "BufWritePre" },
    opts = {
        --formatters by filetype
        formatters_by_ft = {
            python = { "ruff_format", "ruff_organize_imports" },
            javascript = { "prettier" },
            typescript = { "prettier" },
            javascriptreact = { "prettier" },
            typescriptreact = { "prettier" },
            json = { "prettier" },
            jsonc = { "prettier" },
            css = { "prettier" },
            html = { "prettier" },
            vue = { "prettier" },
            java = { "google-java-format" },
            c = { "clang-format" },
            cpp = { "clang-format" },
            ["_"] = { "trim_whitespace" }, --fallback to lisp if nothing listed
        },
        format_on_save = {
            lsp_fallback = true,
            timeout_ms = 500,
        },
    },
    config = function(_, opts)
        require("conform").setup(opts)
        vim.keymap.set({ "n", "v" }, "<leader>cf", function()
            require("conform").format({ async = true, lsp_fallback = true })
        end, { desc = "Format with Conform" })
    end,
}

