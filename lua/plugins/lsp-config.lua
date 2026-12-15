return {
    {
        "mason-org/mason-lspconfig.nvim",
        lazy = false,
        dependencies = {
            { "mason-org/mason.nvim", opts = {} },
            "neovim/nvim-lspconfig",
            "hrsh7th/cmp-nvim-lsp", -- 1. Add cmp-nvim-lsp dependency
        },
        opts = {
            -- List the LSP servers you want Mason to install automatically
            ensure_installed = {
                "lua_ls",
                "pyright",
                "docker_compose_language_service",
                "dockerls",
                "ts_ls",
                "html",
            },
        },
        config = function(_, opts)
            -- 2. Get capabilities from cmp_nvim_lsp
            local capabilities = require("cmp_nvim_lsp").default_capabilities()

            -- 3. Apply capabilities globally to ALL LSP server
            vim.lsp.config("*", {
                capabilities = capabilities,
            })

            -- 4. Apply custom server settings BEFORE mason-lspconfig enables them
            vim.lsp.config("lua_ls", {
                settings = {
                    Lua = {
                        diagnostics = { globals = { "vim" } },
                    },
                },
            })

            vim.lsp.config("ts_ls", {
                settings = {
                    typescript = {
                        inlayHints = {
                            includeInlayParameterNameHints = "all",
                        },
                    },
                },
            })
            
            vim.lsp.config("html", {
                filetypes = { "html", "templ" },
            })

            -- 2. Initialize mason-lspconfig (auto-installs & calls vim.lsp.enable())
            require("mason-lspconfig").setup(opts)

            -- 3. Set keymaps only when an LSP attaches to a buffer
            vim.api.nvim_create_autocmd("LspAttach", {
                group = vim.api.nvim_create_augroup("UserLspConfig", { clear = true }),
                callback = function(ev)
                    local map_opts = { buffer = ev.buf }
                    vim.keymap.set("n", "K", vim.lsp.buf.hover, map_opts)
                    vim.keymap.set("n", "<leader>gd", vim.lsp.buf.definition, map_opts)
                    vim.keymap.set("n", "<leader>gr", vim.lsp.buf.references, map_opts)
                    vim.keymap.set({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, map_opts)
                    vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, map_opts)
                end,
            })
        end,
    },
}
