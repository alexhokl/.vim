-- lua/config/format.lua
-- ����-������ �� ����  –  Conform.nvim wraps every tool behind one API
-- https://github.com/stevearc/conform.nvim
-- Homebrew installs tools outside the default $PATH of GUI-launched Neovim on
-- macOS, so use its absolute path there; on Linux the tools are in /usr/bin or
-- /usr/local/bin, which are always on $PATH
local function system_tool(name)
  if vim.fn.has("mac") == 1 then
    return "/opt/homebrew/bin/" .. name
  end
  return name
end

require("conform").setup({
  format_on_save = {
    -- These options will be passed to conform.format()
    timeout_ms = 500,
    lsp_format = "fallback",
  },
  formatters_by_ft = {
    cs = { lsp_format = "prefer" }, -- roslyn LSP handles formatting
    d2 = { "d2" },
    go = { "goimports", "gofumpt" }, -- fallback chain
    hcl = { "terraform_fmt" },
    javascript = { "biome-organize-imports", "biome" },
    json = { "jq" },
    jsx = { "biome-organize-imports", "biome" },
    lua = { "stylua" },                     -- needs stylua in $PATH
    python = { "ruff_format", "ruff_fix" }, -- needs ruff in $PATH
    nix = { "alejandra" },
    -- markdown = { "mdformat" },
    rust = { "rustfmt", lsp_format = "fallback" },
    terraform = { "terraform_fmt" },
    ["terraform-vars"] = { "terraform_fmt" },
    toml = { "taplo" },
    tsx = { "biome-organize-imports", "biome" },
    typescript = { "biome-organize-imports", "biome" },
    yaml = { "yamlfmt" },
    -- Use the "_" filetype to run formatters on filetypes that don't
    -- have other formatters configured.
    ["_"] = { "trim_whitespace" },
  },
  -- extra-exe overrides: Homebrew paths on macOS; go-installed tools in ~/git/bin on all systems
  formatters = {
    alejandra = { command = system_tool("alejandra"), args = { "--quiet", "-" } },
    biome = { command = system_tool("biome") },
    d2 = { command = vim.uv.os_homedir() .. "/git/bin/d2" },
    gofumpt = { command = vim.uv.os_homedir() .. "/git/bin/gofumpt" },
    ruff = { command = system_tool("ruff") },
    stylua = { command = system_tool("stylua") },
    taplo = { command = system_tool("taplo") },
  },
})
