--What is cmp.lua
return {
    "hrsh7th/nvim-cmp",
    event = "InsertEnter",
    dependencies = {
        "hrsh7th/cmp-nvim-lsp",
        "hrsh7th/cmp-buffer",
        "hrsh7th/cmp-path",
        "L3MON4D3/LuaSnip",
        "saadparwaiz1/cmp_luasnip",
        "rafamadriz/friendly-snippets",
    },
    config = function()
        vim.o.completeopt = "menu,menuone,noselect"
        local cmp = require("cmp")
        local ok_ls, luasnip = pcall(require, "luasnip")
        local sources = {
            { name = "nvim_lsp" },
            { name = "buffer" },
            { name = "path" },
        }
        if ok_ls then
            table.insert(sources, 2, { name = "luasnip" })
        end
        if ok_ls then
            -- optional: VS Code-style snippets
            pcall(function() require("luasnip.loaders.from_vscode").lazy_load() end)
    end

    cmp.setup({
        snippet = {
            expand = function(args)
                if ok_ls then luasnip.lsp_expand(args.body) end
            end,
        },
        mapping = {
            ["<Tab>"] = cmp.mapping(function(fallback)
                if cmp.visible() then
                    cmp.select_next_item()
                elseif ok_ls and luasnip.expand_or_jumpable() then
                    luasnip.expand_or_jump()
                else
                    fallback()
                end
            end, { "i", "s" }),
            ["<S-Tab>"] = cmp.mapping(function(fallback)
                if cmp.visible() then
                    cmp.select_prev_item()
                elseif ok_ls and luasnip.jumpable(-1) then
                    luasnip.jump(-1)
                else
                    fallback()
                end
            end, { "i", "s" }),
        },
        sources = {
            { name = "nvim_lsp" },
            (ok_ls and { name = "luasnip" } or nil),
            { name = "buffer" },
            { name = "path" },
        },
        formatting = {
        fields = { "abbr", "menu" },
            format = function(entry, item)
                local menu = { nvim_lsp = "[LSP]", luasnip = "[Snip]", buffer = "[Buf]", path = "[Path]" }
                item.menu = menu[entry.source.name] or ("[" .. entry.source.name .. "]")
                return item
            end,
        },
        window = {
            completion = cmp.config.window.bordered(),
            documentation = cmp.config.window.bordered(),
        },
    })
end,
}
            
