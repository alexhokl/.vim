-- lua/config/options.lua

-- Neovim UI Settings
vim.o.number = true         -- Show line numbers
vim.o.relativenumber = true -- Relative line numbers for easy line navigation
vim.o.cursorline = true     -- Highlight the current line
vim.o.signcolumn = "yes"    -- Always show sign column (for gitsigns, LSP) to avoid text shifting
vim.o.colorcolumn = "80"    -- Highlight column 80 as a guideline (e.g. for code width)

-- Indentation and Tabs
vim.o.expandtab = true   -- Use spaces instead of tabs
vim.o.shiftwidth = 2     -- Shift indent by 2 spaces (for autoindent, <<, >>)
vim.o.tabstop = 2        -- A tab counts as 2 spaces
vim.o.smartindent = true -- Smart indentation on new lines
vim.o.autoindent = true  -- Maintain indent of current line on new lines

-- Disable Neovim's bundled markdown ftplugin from forcing 4-space
-- indentation (tabstop/shiftwidth/softtabstop=4), which otherwise overrides
-- our own 2-space settings in ftplugin/markdown.lua.
vim.g.markdown_recommended_style = 0

-- Search Settings
vim.o.ignorecase = true -- Case-insensitive search by default...
vim.o.smartcase = true  -- ... but case-sensitive if query contains capital letters
vim.o.incsearch = true  -- Incremental search (find as you type)
vim.o.hlsearch = true   -- Highlight search matches

-- Performance and UX
vim.o.updatetime = 300     -- Faster update for CursorHold (for gitgutter or diagnostics)
vim.o.timeoutlen = 500     -- Shorten key sequence timeout for a snappier experience
vim.o.splitright = true    -- Open vertical splits to the right
vim.o.splitbelow = true    -- Open horizontal splits below
vim.o.scrolloff = 8        -- Keep 8 lines above/below cursor when scrolling
vim.o.termguicolors = true -- True color support

-- Clipboard
vim.o.clipboard = "unnamedplus" -- Use system clipboard for all yank, delete, paste, etc.

-- Disable backup, swap and restore (handled by git/Nix, and to avoid swap files)
vim.o.swapfile = false
vim.o.backup = false
vim.o.writebackup = false
vim.o.undofile = true                              -- Enable persistent undo
vim.o.undodir = vim.fn.stdpath("state") .. "/undo" -- set undo file directory

-- Misc
vim.o.mouse = "a"   -- Enable mouse support in all modes
vim.o.hidden = true -- Allow switching buffers without saving

--further customisation from jess
vim.o.completeopt = { "longest", "menuone", "preview" }
vim.o.list = true
vim.o.listchars = { tab = "▸ ", trail = "·" }
vim.o.suffixesadd = { ".cs", ".csproj", ".go", ".md" }
vim.o.inccommand = "nosplit"
vim.o.spelllang = { "en_gb" }
vim.o.makeprg = 'task'

if vim.fn.has('folding') == 1 then
  vim.o.foldmethod = 'expr'
  -- nvim_treesitter#foldexpr() was removed in the nvim-treesitter rewrite;
  -- use Neovim's built-in treesitter fold expression instead. Neovim 0.13+
  -- accepts the Lua function directly (called with no arguments, it folds
  -- v:lnum).
  vim.o.foldexpr = vim.treesitter.foldexpr
  vim.o.foldlevel = 99
  vim.o.foldlevelstart = 99
end
