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

" Clear search highlighting with `Ctrl+C`
nnoremap <silent> <C-c> :nohl<CR>

" Open Netrw with `-` like oil.nvim
nnoremap <silent> - :let f=expand('%:t') <Bar> Explore <Bar> if !empty(f) <Bar> silent! call search('\V\C\<' . escape(f, '\') . '\>') <Bar> endif<CR>

" Check text object highlight group
nnoremap <silent> <leader>ct :echo map(synstack(line('.'), col('.')), 'synIDattr(v:val, "name")')<CR>
