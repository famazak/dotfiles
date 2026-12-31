return {
  -- LSP overrides: use PATH ty & ruff (from uv), disable pyright/basedpyright
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        ty = {
          enabled = true,
          mason = false,
        },
        ruff = {
          enabled = true,
          mason = false,
        },
        pyright = {
          enabled = false,
          mason = false,
        },
        basedpyright = {
          enabled = false,
          mason = false,
        },
      },
    },
  },

  -- Mason: install formatters, linters, and DAP adapters
  -- (ty & ruff come from uv in ~/.local/bin; rust-analyzer/clippy/rustfmt come from rustup)
  {
    "mason-org/mason.nvim",
    opts = function(_, opts)
      opts.ensure_installed = opts.ensure_installed or {}
      local extra_tools = {
        -- C / C++
        "clang-format",
        "codelldb",
        -- Python
        "debugpy",
        -- TypeScript / JavaScript
        "prettier",
        "eslint_d",
        "js-debug-adapter",
        -- Go
        "goimports",
        "golangci-lint",
        "delve",
      }
      local seen = {}
      local deduped = {}
      for _, tool in ipairs(opts.ensure_installed) do
        if not seen[tool] then
          table.insert(deduped, tool)
          seen[tool] = true
        end
      end
      for _, tool in ipairs(extra_tools) do
        if not seen[tool] then
          table.insert(deduped, tool)
          seen[tool] = true
        end
      end
      opts.ensure_installed = deduped
    end,
  },

  -- Formatting on save (LazyVim wires conform.nvim to auto-format on save by default)
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        c = { "clang-format" },
        cpp = { "clang-format" },
        python = { "ruff_format" },
        typescript = { "prettier" },
        typescriptreact = { "prettier" },
        javascript = { "prettier" },
        javascriptreact = { "prettier" },
        rust = { "rustfmt" },
        go = { "goimports", "gofmt" },
      },
    },
  },

  -- Linting (Python linting stays on ruff LSP to avoid duplicate diagnostics)
  {
    "mfussenegger/nvim-lint",
    opts = {
      linters_by_ft = {
        typescript = { "eslint_d" },
        typescriptreact = { "eslint_d" },
        go = { "golangcilint" },
      },
    },
  },
}
