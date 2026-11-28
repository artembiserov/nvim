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
          opencode = {
            cmd = { "opencode" },
          },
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
        },
      },
    },
    config = function(_, opts)
      require("sidekick").setup(opts)
      -- opencode v2 держит общий фоновый сервер (`opencode serve --service`), который слушает порт.
      -- sidekick принимает его за запущенный TUI opencode (так было в v1) и добавляет
      -- в список как external-сессию. Открыть такую сессию нельзя, поэтому выбор
      -- пункта "opencode 87681" ничего не делает. Убираем этот backend, чтобы в
      -- списке оставались только реальные TUI (они стартуют в терминале sidekick).
      local Session = require("sidekick.cli.session")
      Session.setup() -- загружает tools и регистрирует backend opencode
      Session.backends.opencode = nil
    end,
  },
}
