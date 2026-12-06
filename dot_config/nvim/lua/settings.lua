local opt = vim.opt

-- Line numbers
opt.number = true
opt.relativenumber = true

-- Tabs & indentation
opt.tabstop = 2
opt.shiftwidth = 2
opt.expandtab = true
opt.autoindent = true

-- Search
opt.ignorecase = true
opt.smartcase = true

-- Appearance
opt.termguicolors = true
opt.signcolumn = "yes"
opt.cursorline = true

-- Clipboard
opt.clipboard = "unnamedplus"

-- Split windows
opt.splitright = true
opt.splitbelow = true

-- Backspace
opt.backspace = "indent,eol,start"

-- Disable swap files
opt.swapfile = false

-- Prevent LSP semantic tokens from overriding treesitter heading colors
-- in markdown/MDX files (semantic tokens have priority 120 vs treesitter's 100).
vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    local ft = vim.bo[args.buf].filetype
    if ft == "markdown" or ft == "mdx" then
      vim.lsp.semantic_tokens.enable(false, { bufnr = args.buf })
    end
  end,
})
