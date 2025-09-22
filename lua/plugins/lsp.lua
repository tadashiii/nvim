--lsp
return {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
    config = function()
        vim.api.nvim_create_autocmd("LspAttach", {
            callback = function(args)
                local bufnr = args.buf
                local client = vim.lsp.get_client_by_id(args.data.client_id)
                local map = function(mode, lhs, rhs, desc)
                    vim.keymap.set(mode, lhs, rhs, {buffer = bufnr, desc = "LSP: " .. desc })
                end
                map("n", "gd", vim.lsp.buf.definition,       "Goto Definition")
                map("n", "gD", vim.lsp.buf.declaration,      "Goto Declaration")
                map("n", "gr", vim.lsp.buf.references,       "References")
                map("n", "gi", vim.lsp.buf.implementation,   "Goto Implementations")
                map("n", "K",  vim.lsp.buf.hover,            "Hover")
                map("n", "<leader>rn", vim.lsp.buf.rename,   "Rename")
                map("n", "<leader>ca", vim.lsp.buf.code_action, "Code Action")
                map("n", "[d", vim.diagnostic.goto_prev,     "Prev Diagnostic")
                map("n", "]d", vim.diagnostic.goto_next,     "Next Diagnostic")
                map({ "n", "v" }, "<leader>cf", function() vim.lsp.buf.format({ async = true }) end, "Format")

                if client and client.name == "tsserver" then
                    client.server_capabilities.documentFormattingProvider = false
                    client.server_capabilities.documentRangeFormattingProvider = false
                end
            end,
        })

        --Capabilities work with cmp
        local ok, cmp_caps = pcall(require, "cmp_nvim_lsp")
        local capabilities = ok and cmp_caps.default_capabilities()
                             or vim.lsp.protocol.make_client_capabilities()
        local capabilities = require("cmp_nvim_lsp").default_capabilities() 
        --Servers
        vim.lsp.config("pyright", {
            capabilities = capabilities,
            settings = { python = { analysis = { typeCheckingMode = "basic" } } },
        })
        vim.lsp.config("tsserver", {
            capabilities = capabilities,
            init_options = { hostInfo = "neovim" },
            single_file_support = true,
        })
        vim.lsp.config("clangd", {
            capabilities = capabilities,
            cmd = { "/opt/homebrew/opt/llvm/bin/clangd", "--background-index" },
        })

        --Enable servers
        vim.lsp.enable({ "pyright", "tsserver", "clangd" })
    end,
}
