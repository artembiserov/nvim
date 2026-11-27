local function has_gemfile()
  return vim.fs.find("Gemfile", { upward = true, path = vim.fn.getcwd() })[1] ~= nil
end

return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        rubocop = {
          mason = false,
          cmd = has_gemfile() and { "bundle", "exec", "rubocop", "--lsp" } or { "rubocop", "--lsp" },
        },
      },
    },
  },
}
