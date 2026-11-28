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
          aider = {
            cmd = { "aider", "--model", "deepseek/deepseek-flash" },
          },
        },
      },
    },
  },
}
