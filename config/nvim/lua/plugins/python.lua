-- Python: basedpyright (completion / type checking) + ruff (lint / format)

---@type LazySpec
return {
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    opts = function(_, opts)
      opts.ensure_installed = vim.list_extend(opts.ensure_installed or {}, { "basedpyright", "ruff" })
    end,
  },
  {
    "AstroNvim/astrolsp",
    ---@type AstroLSPOpts
    opts = {
      handlers = {
        pylsp = false, -- replaced by basedpyright + ruff
      },
      config = {
        basedpyright = {
          settings = {
            basedpyright = {
              analysis = {
                -- default "recommended" is very strict; "standard" matches pyright
                typeCheckingMode = "standard",
              },
            },
          },
        },
        ruff = {
          on_attach = function(client)
            -- let basedpyright handle hover
            client.server_capabilities.hoverProvider = false
          end,
        },
      },
    },
  },
}
