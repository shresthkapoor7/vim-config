local opt = vim.opt

opt.relativenumber = false
opt.number = true

opt.tabstop = 2
opt.shiftwidth = 2
opt.expandtab = true
opt.autoindent = true
opt.smartindent = true

opt.wrap = false
opt.ignorecase = true
opt.smartcase = true

opt.cursorline = true

opt.termguicolors = true
opt.background = "dark"
opt.signcolumn = "yes"

opt.backspace = { "indent", "eol", "start" }

opt.clipboard:append("unnamedplus")

opt.splitright = true
opt.splitbelow = true

opt.iskeyword:append("-")

-- Better UX
opt.scrolloff = 8          -- Keep 8 lines above/below cursor
opt.sidescrolloff = 8
opt.pumheight = 10         -- Popup menu height
opt.cmdheight = 1
opt.showmode = false       -- Don't show -- INSERT -- (lualine handles it)
opt.updatetime = 200       -- Faster CursorHold
opt.timeoutlen = 300       -- Faster which-key popup
opt.undofile = true        -- Persistent undo
opt.swapfile = false
opt.backup = false
opt.hlsearch = true        -- Highlight search results
opt.incsearch = true       -- Incremental search
