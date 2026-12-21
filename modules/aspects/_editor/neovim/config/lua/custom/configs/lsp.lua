-- [[ Configure LSP ]]

if vim.g.vscode then
  return
end

-- Each server must be on PATH from nix: add its package in
-- modules/aspects/_editor/neovim/default.nix too.
local servers = {
  -- clangd = {},
  -- gopls = {},
  nixd = {
    settings = {
      nixd = {
        formatting = {
          command = { "nixfmt" },
        },
      },
    },
  },
  bashls = {},
  -- pylsp = {
  --   settings = {
  --     pylsp = {
  --       plugins = {
  --         ruff = {
  --           enabled = true,
  --           extendSelect = { 'I' }
  --         },
  --         mypy = {
  --           enabled = true
  --         },
  --       },
  --       configurationSources = { 'mypy', 'ruff' }
  --     }
  --   }
  -- },
  ruff = {},
  basedpyright = {
    settings = {
      basedpyright = {
        analysis = {
          inlayHints = {
            callArgumentNames = false,
          },
        },
      },
    },
  },
  -- rust_analyzer is managed by rust-tools.nvim.
  -- html/cssls/jsonls come from vscode-langservers-extracted.
  html = { filetypes = { "html", "twig", "hbs" } },
  cssls = {},
  jsonls = {},
  clangd = {},
  -- From the opam switch, not nixpkgs.
  ocamllsp = {},
  -- leanls is managed by lean.nvim.
  taplo = {},
  texlab = {},
  tinymist = {},

  lua_ls = {
    settings = {
      Lua = {
        workspace = { checkThirdParty = false },
        telemetry = { enable = false },
        format = { enable = false }, -- stylua, see plugins/conform.lua
      },
    },
  },

  millet = {},
}

vim.lsp.config("*", { capabilities = require("blink.cmp").get_lsp_capabilities() })

for server, opts in pairs(servers) do
  vim.lsp.config(server, opts)
  vim.lsp.enable(server)
end

-- Every client, including those lean, coq and rustaceanvim start. Neovim sets
-- most maps itself (`:h lsp-defaults`); a bare `gr` map would delay every
-- `gr*` default.
vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("custom-lsp", { clear = true }),
  callback = function(args)
    local nmap = function(keys, func, desc)
      vim.keymap.set("n", keys, func, { buffer = args.buf, desc = "LSP: " .. desc })
    end

    nmap("gd", vim.lsp.buf.definition, "[G]oto [D]efinition")
    nmap("gD", vim.lsp.buf.declaration, "[G]oto [D]eclaration")

    -- Pickers, a real gain over the built-in quickfix UI. Not `<leader>ds`:
    -- it is a prefix of the debugger's step maps.
    nmap("<leader>ss", function()
      Snacks.picker.lsp_symbols()
    end, "[S]earch document [S]ymbols")
    nmap("<leader>ws", function()
      Snacks.picker.lsp_workspace_symbols()
    end, "[W]orkspace [S]ymbols")

    -- Lesser used LSP functionality
    nmap("<leader>wa", vim.lsp.buf.add_workspace_folder, "[W]orkspace [A]dd Folder")
    nmap("<leader>wr", vim.lsp.buf.remove_workspace_folder, "[W]orkspace [R]emove Folder")
    nmap("<leader>wl", function()
      print(vim.inspect(vim.lsp.buf.list_workspace_folders()))
    end, "[W]orkspace [L]ist Folders")
  end,
})

vim.lsp.inlay_hint.enable(true)

vim.diagnostic.config({
  virtual_lines = {
    current_line = true,
  },
  underline = true,
  virtual_text = false,
  severity_sort = true,

  -- Declared here: `vim.fn.sign_define` no longer reaches diagnostics.
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = " ",
      [vim.diagnostic.severity.WARN] = " ",
      [vim.diagnostic.severity.INFO] = " ",
      [vim.diagnostic.severity.HINT] = "󰌵",
    },
  },

  -- Show the diagnostic float when jumping with the built-in `[d` / `]d`.
  jump = {
    on_jump = function(_, bufnr)
      vim.diagnostic.open_float({ bufnr = bufnr, scope = "cursor" })
    end,
  },
})
