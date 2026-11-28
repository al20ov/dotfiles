-- From https://dotfiles.substack.com/p/native-lsp-in-neovim-012
--
-- I was worried about all these vim.lsp.enable() but apparently LSPs only
-- activate when needed (terraformls starts up when a tf or hcl file is opened)
--
-- For more details, see https://github.com/neovim/nvim-lspconfig/blob/master/doc/configs.md

-- Lua
vim.lsp.config('lua_ls', {
    settings = {
        Lua = {
            runtime = {
                version = 'LuaJIT',
            },
            diagnostics = {
                globals = {
                    'vim',
                    'require',
                }
            },
            workspace = {
                checkThirdParty = false,
                library = {
                    vim.env.VIMRUNTIME,
                },
            },
            telemetry = {
                enable = false
            }
        }
    }
})
vim.lsp.enable('lua_ls')

-- Terraform
vim.lsp.config('terraformls', {
    init_options = {
        indexing = {
            ignorePaths = { '.terraform' }
        }
    }
})
vim.lsp.enable('terraformls')

-- Go
vim.lsp.enable('gopls')

-- Zig
vim.lsp.enable('zls')

-- Bash
vim.lsp.enable('bashls')

-- Astro
-- npm i -g @astrojs/language-server
--
-- I'm not 100% sure but it looks like typescript needs to be installed as a dev dependency for this to work?
-- I got it to work by running `npm i --save-dev typescript@~6` in one of my projects though.
vim.lsp.enable('astro')

-- TailwindCSS
-- npm i -g @tailwindcss/language-server
vim.lsp.enable('tailwindcss')
