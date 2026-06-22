-- Use an on_attach function to only map to the following keys
-- after the language server attaches to the current buffer
local on_attach = function(client, bufnr)
    -- Enable completion triggered by <c-x><c-o>
    -- vim.api.nvim_buf_set_option(bufnr, 'omnifunc', 'v:lua.vim.lsp.omnifunc')

    -- Mappings.
    -- See `:help vim.lsp.*` for documentation on any of the below functions
    local bufopts = { noremap=true, silent=true, buffer=bufnr }
    vim.keymap.set('n', 'gD', vim.lsp.buf.declaration, bufopts)
    vim.keymap.set('n', 'gd', vim.lsp.buf.definition, bufopts)
    vim.keymap.set('n', 'K', vim.lsp.buf.hover, bufopts)
    vim.keymap.set('n', 'gi', vim.lsp.buf.implementation, bufopts)
    vim.keymap.set('n', 'gr', vim.lsp.buf.references, bufopts)
    vim.keymap.set('n', '<Leader>rn', vim.lsp.buf.rename, bufopts)
    vim.keymap.set('n', '<Leader>ca', vim.lsp.buf.code_action, bufopts)
    vim.keymap.set('n', '<Leader>f', function() vim.lsp.buf.format { async = true } end, bufopts)

    vim.keymap.set('n', '<Leader>wa', vim.lsp.buf.add_workspace_folder, bufopts)
    vim.keymap.set('n', '<Leader>wr', vim.lsp.buf.remove_workspace_folder, bufopts)
    vim.keymap.set('n', '<Leader>wl', function()
        print(vim.inspect(vim.lsp.buf.list_workspace_folders()))
    end, bufopts)
end

Prequire("mason").setup({
    -- The directory in which to install packages.
    -- install_root_dir = path.concat { vim.fn.stdpath "data", "mason" },

    -- Where Mason should put its bin location in your PATH. Can be one of:
    -- - "prepend" (default, Mason's bin location is put first in PATH)
    -- - "append" (Mason's bin location is put at the end of PATH)
    -- - "skip" (doesn't modify PATH)
    ---@type '"prepend"' | '"append"' | '"skip"'
    PATH = "prepend",

    pip = {
        -- Whether to upgrade pip to the latest version in the virtual environment before installing packages.
        upgrade_pip = false,

        -- These args will be added to `pip install` calls. Note that setting extra args might impact intended behavior
        -- and is not recommended.
        --
        -- Example: { "--proxy", "https://proxyserver" }
        install_args = {},
    },

    -- Controls to which degree logs are written to the log file. It's useful to set this to vim.log.levels.DEBUG when
    -- debugging issues with package installations.
    log_level = vim.log.levels.INFO,

    -- Limit for the maximum amount of packages to be installed at the same time. Once this limit is reached, any further
    -- packages that are requested to be installed will be put in a queue.
    max_concurrent_installers = 4,

    github = {
        -- The template URL to use when downloading assets from GitHub.
        -- The placeholders are the following (in order):
        -- 1. The repository (e.g. "rust-lang/rust-analyzer")
        -- 2. The release version (e.g. "v0.3.0")
        -- 3. The asset name (e.g. "rust-analyzer-v0.3.0-x86_64-unknown-linux-gnu.tar.gz")
        download_url_template = "https://github.com/%s/releases/download/%s/%s",
    },

    -- The provider implementations to use for resolving package metadata (latest version, available versions, etc.).
    -- Accepts multiple entries, where later entries will be used as fallback should prior providers fail.
    -- Builtin providers are:
    --   - mason.providers.registry-api (default) - uses the https://api.mason-registry.dev API
    --   - mason.providers.client                 - uses only client-side tooling to resolve metadata
    providers = {
        "mason.providers.registry-api",
        "mason.providers.client",
    },

    ui = {
        -- Whether to automatically check for new versions when opening the :Mason window.
        check_outdated_packages_on_open = true,

        -- The border to use for the UI window. Accepts same border values as |nvim_open_win()|.
        border = "none",

        icons = {
            package_installed = "✓",
            package_pending = "➜",
            package_uninstalled = "✗"
        },

        keymaps = {
            -- Keymap to expand a package
            -- toggle_package_expand = "<CR>",
            -- Keymap to install the package under the current cursor position
            install_package = "i",
            -- Keymap to reinstall/update the package under the current cursor position
            update_package = "u",
            -- Keymap to check for new version for the package under the current cursor position
            check_package_version = "c",
            -- Keymap to update all installed packages
            update_all_packages = "U",
            -- Keymap to check which installed packages are outdated
            check_outdated_packages = "C",
            -- Keymap to uninstall a package
            uninstall_package = "X",
            -- Keymap to cancel a package installation
            cancel_installation = "<C-c>",
            -- Keymap to apply language filter
            apply_language_filter = "<C-f>",
        },
    },
})

Prequire("mason-lspconfig").setup({
    -- A list of servers to automatically install if they're not already installed. Example: { "rust_analyzer@nightly", "sumneko_lua" }
    -- This setting has no relation with the `automatic_installation` setting.
    ensure_installed = {
        -- "bashls",
        -- "pylsp",
        -- "lua_ls",
        -- "yamlls",
    },

    -- Whether servers that are set up (via lspconfig) should be automatically installed if they're not already installed.
    -- This setting has no relation with the `ensure_installed` setting.
    -- Can either be:
    --   - false: Servers are not automatically installed.
    --   - true: All servers set up via lspconfig are automatically installed.
    --   - { exclude: string[] }: All servers set up via lspconfig, except the ones provided in the list, are automatically installed.
    --       Example: automatic_installation = { exclude = { "rust_analyzer", "solargraph" } }
    automatic_installation = false,
})

-- -- mason-lspconfig < 2.0.0
-- Prequire("mason-lspconfig").setup_handlers({
--     -- The first entry (without a key) will be the default handler
--     -- and will be called for each installed server that doesn't have
--     -- a dedicated handler.
--     function (server_name) -- default handler (optional)
--         Prequire("lspconfig")[server_name].setup {
--             on_attach = on_attach,
--             autostart = true,
--         }
--     end,
--
--     -- Next, you can provide a dedicated handler for specific servers.
--     -- NOTE: rope import issue solved by $ pip install -U python-lsp-server[all]
--     -- https://github.com/python-lsp/python-lsp-server/issues/558
--     ["pylsp"] = function()
--         Prequire("lspconfig").pylsp.setup({
--             cmd = {"pylsp"},
--             filetypes = {"python"},
--             settings = {
--                 pylsp = {
--                     configurationSources = {"pycodestyle"},
--                     plugins = {
--                         autopep8 = { enabled = true },
--                         flake8 = { enabled = false },
--                         jedi_completion = { enabled = true },
--                         jedi_definition = { enabled = true },
--                         jedi_hover = { enabled = true },
--                         jedi_references = { enabled = true },
--                         jedi_signature_help = { enabled = true },
--                         jedi_symbols = { enabled = true },
--                         mccabe = { enabled = true },  -- cyclic complexity chekcs
--                         pycodestyle = { enabled = true },
--                         pyflakes = { enabled = true },
--                         mypy = { enabled = false },
--                         isort = { enabled = false },
--                         yapf = { enabled = false },
--                         preload = { enabled = true },
--                         rope_completion = { enabled = false },
--                     }
--                 }
--             },
--             on_attach = on_attach,
--         })
--     end,
--     ["lua_ls"] = function ()
--         Prequire("lspconfig").lua_ls.setup({
--             settings = {
--                 Lua = {
--                     diagnostics = {
--                         globals = { "vim" }
--                     }
--                 }
--             }
--         })
--     end
-- })

vim.lsp.config(
    'pylsp',
    {
        cmd = {"pylsp"},
        filetypes = {"python"},
        settings = {
            pylsp = {
                configurationSources = {"pycodestyle"},
                plugins = {
                    autopep8 = { enabled = true },
                    flake8 = { enabled = false },
                    jedi_completion = { enabled = true },
                    jedi_definition = { enabled = true },
                    jedi_hover = { enabled = true },
                    jedi_references = { enabled = true },
                    jedi_signature_help = { enabled = true },
                    jedi_symbols = { enabled = true },
                    mccabe = { enabled = true },  -- cyclic complexity chekcs
                    pycodestyle = { enabled = true },
                    pyflakes = { enabled = true },
                    mypy = { enabled = false },
                    isort = { enabled = false },
                    yapf = { enabled = false },
                    preload = { enabled = true },
                    rope_completion = { enabled = false },
                }
            }
        },
        on_attach = on_attach,
    }
)
vim.lsp.config(
    'lua_ls',
    {
        settings = {
            Lua = {
                diagnostics = {
                    globals = { "vim" }
                }
            }
        }
    }
)
vim.lsp.config(
    'pyre',
    {
        -- Only start pyre when .pyre_configuration exists; without it pyre crashes.
        root_dir = function(fname)
            return vim.fs.root(fname, '.pyre_configuration')
        end,
    }
)
