let mapleader=" "

" Indenting selections
xnoremap > >gv
xnoremap < <gv

" Moving selections
xnoremap J :m '>+1<CR>gv=gv
xnoremap K :m '<-2<CR>gv=gv

" Moving between splits
nnoremap <C-h> <C-w>h
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k
nnoremap <C-l> <C-w>l

xnoremap <C-h> <C-w>h
xnoremap <C-j> <C-w>j
xnoremap <C-k> <C-w>k
xnoremap <C-l> <C-w>l

" Clear search highlighting with Ctrl+c
nnoremap <silent> <C-c> :nohl<CR>

" Open Netrw with `-` like oil.nvim
nnoremap <silent> - :let f=expand('%:t') <Bar> Explore <Bar> if !empty(f) <Bar> silent! call search('\V\C\<' . escape(f, '\') . '\>') <Bar> endif<CR>

" Navigating completion popup menu
inoremap <expr> <Tab>   pumvisible() ? "\<C-n>" : "\<Tab>"
inoremap <expr> <S-Tab> pumvisible() ? "\<C-p>" : "\<S-Tab>"
inoremap <expr> <cr>    pumvisible() ? asyncomplete#close_popup() : "\<cr>"

" Navigating LSP hover/diagnostic popup
nnoremap <expr> <C-f> exists('*lsp#scroll') ? lsp#scroll(+4) : "\<C-f>"
nnoremap <expr> <C-b> exists('*lsp#scroll') ? lsp#scroll(-4) : "\<C-b>"
