--Comments
return{
    "numToStr/Comment.nvim",
    keys = {
        { "gc", mode = { "n", "v" } },
        { "gb", mode = { "n", "v" } },
    },
    dependencies = { "JoosepAlviste/nvim-ts-context-commentstring" },
    config = function()
        local ok, ctx = pcall(require, "ts_context_commentstring.integrations.comment_nvim")
        require("Comment").setup({ pre_hook = ok and ctx.create_pre_hook() or nil })
    end,
}
