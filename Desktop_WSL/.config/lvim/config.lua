-- Read the docs: https://www.lunarvim.org/docs/configuration
-- Example configs: https://github.com/LunarVim/starter.lvim
-- Video Tutorials: https://www.youtube.com/watch?v=sFA9kX-Ud_c&list=PLhoH5vyxr6QqGu0i7tt_XoVK9v-KvZ3m6
-- Forum: https://www.reddit.com/r/lunarvim/
-- Discord: https://discord.com/invite/Xb9B4Ny
--
lvim.plugins = {
  { "godlygeek/tabular" },
  { "tree-sitter-systemverilog" },


  -- Colorschemes
  -- { "Th3Whit3Wolf/space-nvim"},
  -- { "catppuccin/nvim", 
  --   name = "catppuccin",
  --   priority = 1000
  -- },
}

-- lvim.colorscheme = "catppuccin-mocha"

-- Disable autopairs to avoid automatic closing brackets being inserted
lvim.builtin.autopairs.active = false

-- Configure some options for lifequality
vim.opt.fileformats = "unix,dos"
vim.opt.mousehide=true
--vim.opt.mouse=

vim.opt.redrawtime=10000

-- Disable window flashin
vim.opt.visualbell=false

vim.opt.ignorecase=false
vim.opt.cindent=true
vim.opt.smartindent=false
vim.opt.autoindent=true
vim.opt.expandtab=true
vim.opt.shiftwidth=4
vim.opt.softtabstop=4
vim.opt.tabstop=4
vim.opt.cinkeys="!^F"
vim.opt.backup=false
vim.opt.writebackup=false
vim.opt.swapfile=false
vim.opt.wrap=false
vim.opt.ruler=true
vim.opt.nu=true
vim.opt.cursorline=true
vim.opt.relativenumber=true

-- Enable folding based on indent. Set all folds to be open
-- vim.opt.foldmethod="indent"
-- vim.opt.foldcolumn="2"
-- vim.opt.foldlevel=1000

-- Chanve <Leader>
lvim.leader=","
vim.g.mapleader=","

vim.opt.hlsearch=true
vim.opt.wrapscan=true
vim.opt.incsearch=false

-- Do not break lines
vim.opt.textwidth=0

-- Timeout length. Reduce the length to avoid extraneous delays in vim
-- when multiple maps start with the same letter
vim.opt.timeoutlen=1

-- Disable wrap around with comments
-- vim.opt.formatoptions="tqj"
vim.cmd('autocmd FileType * set formatoptions-=cro')

-- Disable preview of regular expresions
vim.opt.inccommand=""


-- For some reason.. someday I'll fix it
vim.keymap.set({'n'},'<F5>',':set syntax=systemverilog<CR>')
vim.keymap.set({'n'},'<F6>',':set diffopt+=iwhite<CR>')
vim.keymap.set({'n'},'<F7>',':set diffopt-=iwhite<CR>')
vim.keymap.set({'n'},'<F8>','windo set scrollbind<bar>windo set noscrollbind<CR>')
vim.keymap.set({'n'},'<F9>',':set relativenumber!<bar>set relativenumber?<CR>')
vim.keymap.set({'n'},'<F10>',':colorscheme catppuccin-latte<CR>')
vim.keymap.set({'n'},'<F11>',':colorscheme catppuccin-mocha<CR>')
vim.keymap.set({'n'},'<F12>',':set paste!<bar>set nopaste?<CR>')

-- Add these lines to avoid the issue of hitting ESC and then j/k while in 
-- in insert mode, which causes lines to move around
lvim.keys.insert_mode["<A-j>"] = false
lvim.keys.insert_mode["<A-k>"] = false
lvim.keys.normal_mode["<A-j>"] = false
lvim.keys.normal_mode["<A-k>"] = false
lvim.keys.visual_block_mode["<A-j>"] = false
lvim.keys.visual_block_mode["<A-k>"] = false
lvim.keys.visual_block_mode["J"] = false
lvim.keys.visual_block_mode["K"] = false

