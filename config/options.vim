" Cursor styles
let &t_SI="\e[5 q"
let &t_SR="\e[3 q"
let &t_EI="\e[2 q"

" Netrw
let g:netrw_banner=0
let g:netrw_liststyle=0

" Appearance
if exists('+termguicolors') && ($COLORTERM ==# 'truecolor' || $COLORTERM ==# '24bit')
    set termguicolors
endif

syntax enable
filetype plugin indent on
colorscheme slate_modern

set number
set relativenumber
set signcolumn=yes
set cursorline

set laststatus=2
set cmdheight=1

" Indentation
set tabstop=4
set softtabstop=4
set shiftwidth=4
set shiftround
set autoindent

" Window
set nowrap
set scrolloff=8
set sidescrolloff=8

set splitbelow
set splitright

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
set noswapfile
set nobackup
set undofile

let s:undodir = expand('~/.vim/undodir')
if !isdirectory(s:undodir)
    call mkdir(s:undodir, 'p')
endif
let &undodir = s:undodir

" Clipboard
" set clipboard=unnamedplus " Not available in my Vim 8.0 installation
