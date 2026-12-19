" Appearance
if exists('+termguicolors') && ($COLORTERM ==# 'truecolor' || $COLORTERM ==# '24bit')
    set termguicolors
endif

syntax enable
filetype plugin indent on
colorscheme graphite

set number
set relativenumber
set signcolumn=yes
set cursorline
set laststatus=2

" Indentation
set tabstop=4
set softtabstop=4
set shiftwidth=4
set shiftround
set autoindent
set expandtab

" Window
set nowrap
set scrolloff=8
set sidescrolloff=8

set splitbelow
set splitright
set ruler

" Search
set ignorecase
set smartcase
set hlsearch
set incsearch

set wildmenu
set wildmode=full
set path+=**
set wildignore+=**/.git/**,**/target/**

" Files and undo
set fileformat=unix
set noswapfile
set nobackup
set undofile

let s:undodir = expand('~/.vim/undodir')
if !isdirectory(s:undodir)
    call mkdir(s:undodir, 'p')
endif
let &undodir = s:undodir

" Clipboard
if has('clipboard')
	set clipboard+=unnamed,unnamedplus
endif

" Cursor styles
let &t_SI = "\<Esc>[5 q"
let &t_SR = "\<Esc>[3 q"
let &t_EI = "\<Esc>[2 q"

" Netrw
let g:netrw_banner = 0
let g:netrw_liststyle = 0

" Other
set nocompatible
set completeopt=menuone,noinsert,noselect
runtime ftplugin/man.vim
