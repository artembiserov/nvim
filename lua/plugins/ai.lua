return {
  { "catppuccin/nvim", enabled = false },

  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        copilot = { enabled = false },
      },
    },
  },

  {
    "folke/sidekick.nvim",
    opts = {
      -- Отключаем Copilot Next Edit Suggestions
      nes = {
        enabled = false,
      },
      cli = {
        tools = {
          claude = {
            cmd = { "claude" },
            env = {
              ANTHROPIC_BASE_URL = "https://api.deepseek.com/anthropic",
              ANTHROPIC_AUTH_TOKEN = vim.env.DEEPSEEK_API_KEY,
              ANTHROPIC_MODEL = "deepseek-flash[1m]",
              ANTHROPIC_DEFAULT_OPUS_MODEL = "deepseek-flash[1m]",
              ANTHROPIC_DEFAULT_SONNET_MODEL = "deepseek-flash[1m]",
              ANTHROPIC_DEFAULT_HAIKU_MODEL = "deepseek-flash",
              CLAUDE_CODE_SUBAGENT_MODEL = "deepseek-flash",
              CLAUDE_CODE_EFFORT_LEVEL = "max",
              CLAUDE_CODE_AUTO_COMPACT_WINDOW = "786432",
            },
          },
          opencode = {
            cmd = { "opencode" },
          },
        },
      },
    },
  },
}
