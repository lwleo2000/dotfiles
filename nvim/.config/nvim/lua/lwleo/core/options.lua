local opt = vim.opt

-- line numbers
opt.relativenumber = true -- show relative line numbers
opt.number = true         -- shows absolute line number on cursor line (when relative number is on)

-- tabs & indentation
opt.tabstop = 2       -- a tab occupies 2 spaces in display
opt.shiftwidth = 2    -- 2 spaces of indentation added to the beginning of line (useful on autoindent)
opt.expandtab = true  -- expands tab to spaces
opt.autoindent = true -- copies the indentation from the current line to the next line when <Enter> is pressed

-- search settings
opt.ignorecase = true -- ignore case when searching

-- cursor line
opt.cursorline = true -- highlight the current cursor line

-- turn on termguicolors for installed colorscheme to work
opt.termguicolors = true
opt.background = "dark" -- colorschemes that can be light or dark will be made dark
opt.signcolumn =
"yes"                   -- Allowing sign column which reserve a space for sign like custom symbols, so the text will not shift if there is any.

-- backspace
opt.backspace = "indent,eol,start" -- allow backspace on indent, end of line or insert mode start position

-- clipboard
opt.clipboard:append("unnamedplus") -- use system clipboard as default register

-- split windows
opt.splitright = true -- split vertical window to the right
opt.splitbelow = true -- split horizontal window to the bottom

-- turn off swapfile
opt.swapfile = false
