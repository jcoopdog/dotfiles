let mapleader=" "

call plug#begin()

Plug 'm4xshen/hardtime.nvim'
Plug 'Shougo/deoplete.nvim', { 'do': ':UpdateRemotePlugins' }
Plug 'beeender/Comrade'
Plug 'nvim-treesitter/nvim-treesitter', { 'do': ':TSUpdate' }

Plug 'nvim-lualine/lualine.nvim'
Plug 'lukas-reineke/indent-blankline.nvim'
Plug 'j-hui/fidget.nvim'
Plug 'lewis6991/gitsigns.nvim'
Plug 'folke/tokyonight.nvim'

Plug 'stevearc/oil.nvim'
Plug 'nvim-telescope/telescope.nvim', { 'tag': '*' }
    Plug 'nvim-lua/plenary.nvim'
    Plug 'nvim-telescope/telescope-fzf-native.nvim', { 'do': 'make' }
    Plug 'LukasPietzschmann/telescope-tabs'

Plug 'mluders/comfy-line-numbers.nvim'
Plug 'kylechui/nvim-surround'
Plug 'windwp/nvim-autopairs'

call plug#end()

lua << EOF
require("hardtime").setup()
require("nvim-autopairs").setup({})
require("oil").setup({})
require("nvim-surround").setup({})
require("comfy-line-numbers").setup({})
require("gitsigns").setup({})
require("fidget").setup({
    notification = {
        window = {
            winblend = 0,
        }
    }
})
require("lualine").setup({
    options = {
        section_separators = '',
        component_separators = '',
    }
})
require("ibl").setup({
    indent = {
        highlight = {
            "Whitespace",
            "CursorColumn",
        },
        char = ""
    },
    whitespace = {
        highlight = {
            "Whitespace",
            "CursorColumn",
        },
        remove_blankline_trail = false,
    },
    scope = { enabled = false },
})
local actions = require("telescope.actions")
require('telescope').setup({
    defaults = {
        -- border = false,
        prompt_prefix = "-> ",
        borderchars = { "─", "│", "─", "│", "┌", "┐", "┘", "└" },
        mappings = {
            i = {
                ["<esc>"] = "close",
                ["<s-cr>"] = "file_tab",
            }
        }
    }
})
require('telescope').load_extension('fzf')
require('telescope').load_extension('telescope-tabs')
EOF
let g:deoplete#enable_at_startup = 1

set incsearch
set number
set relativenumber
set cursorline
set cursorlineopt=number
set softtabstop=4
set tabstop=4
set shiftwidth=4
set expandtab
set listchars=eol:,tab:│·,space:·,trail:~
set list
set termguicolors
set nowrap
set linebreak
set spelllang=en_us
set ignorecase
"set colorcolumn=100
set concealcursor=c
set inccommand=split
set mouse=nv
set mousemodel=extend
set mousescroll=ver:3,hor:0

lua vim.diagnostic.config({ virtual_text = true })

augroup RnuToggle
    autocmd!
    autocmd InsertEnter * set nornu
    autocmd InsertLeave * set rnu
augroup END

colorscheme tokyonight


inoremap <silent><expr> <TAB>
\ pumvisible() ? "\<C-n>" :
\ <SID>check_back_space() ? "\<TAB>" :
\ deoplete#manual_complete()
function! s:check_back_space() abort "{{{
  let col = col('.') - 1
  return !col || getline('.')[col - 1]  =~ '\s'
endfunction"}}}


nnoremap <silent> <leader>n <cmd>nohlsearch<cr>
"nnoremap <leader>q <cmd>close<cr>
nnoremap <leader>q <cmd>quit<cr>
nnoremap <leader>w <cmd>w<cr>
nnoremap <leader>e <cmd>e<cr>
nnoremap <leader>a <cmd>wall<cr>
nnoremap <leader>b <C-^>
nmap     <leader>c gcc
vmap     <leader>c gc
nmap     <leader>z z=
nnoremap <leader>h <C-W>h
nnoremap <leader>j <C-W>j
nnoremap <leader>k <C-W>k
nnoremap <leader>l <C-W>l
nnoremap <leader>H <C-W>H
nnoremap <leader>J <C-W>J
nnoremap <leader>K <C-W>K
nnoremap <leader>L <C-W>L
nnoremap <leader><leader> <C-w><C-w>
nnoremap <silent> <leader>d <cmd>lua vim.diagnostic.open_float()<cr>
nnoremap <leader>rn :IncRename 
nnoremap <silent> - <cmd>Oil<cr>
nnoremap <leader>ff <cmd>Telescope find_files<cr>
nnoremap <leader>fg <cmd>Telescope live_grep<cr>
nnoremap <leader>fb <cmd>Telescope buffers<cr>
nnoremap <leader>fh <cmd>Telescope help_tags<cr>
nnoremap <leader>fd <cmd>Telescope telescope-tabs list_tabs<cr>
nnoremap <leader>fl <cmd>Telescope oldfiles<cr>
nnoremap U <C-r>
nnoremap Y y$
nnoremap <silent> <Tab> <cmd>tabnext<cr>
nnoremap <silent> <S-Tab> <cmd>tabprev<cr>
nnoremap <S-cr> o<Esc>
vnoremap <Tab> >
vnoremap <S-Tab> <
tmap <esc> <C-S>

command! Q q
command! Wq wq
command! W w

noremap <C-c> <Nop>
noremap <F1> <Nop>
noremap ZZ <Nop>
