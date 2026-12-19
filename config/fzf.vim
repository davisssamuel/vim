" Set fzf layout
let g:fzf_layout = { 'down': '50%' }

" Open files
nnoremap <silent> <C-o> :Files<CR>

" Grep workspace
nnoremap <silent> <C-f> :RG<CR>

let g:fzf_colors = {
    \ 'fg':          ['fg', 'FzfNormal'],
    \ 'bg':          ['bg', 'FzfNormal'],
    \ 'hl':          ['fg', 'FzfMatch'],
    \ 'fg+':         ['fg', 'FzfSelected'],
    \ 'bg+':         ['bg', 'FzfSelected'],
    \ 'hl+':         ['fg', 'FzfMatchSelected'],
    \ 'preview-fg':  ['fg', 'FzfNormal'],
    \ 'preview-bg':  ['bg', 'FzfNormal'],
    \ 'gutter':      ['bg', 'FzfNormal'],
    \ 'pointer':     ['fg', 'FzfTitle'],
    \ 'marker':      ['fg', 'MoreMsg'],
    \ 'border':      ['fg', 'FzfBorder'],
    \ 'header':      ['fg', 'Comment'],
    \ 'info':        ['fg', 'Comment'],
    \ 'spinner':     ['fg', 'MoreMsg'],
    \ 'query':       ['fg', 'FzfTitle'],
    \ 'disabled':    ['fg', 'Comment'],
    \ 'prompt':      ['fg', 'FzfTitle']
    \ }

" let g:fzf_colors = {
"     \ 'fg':         ['fg', 'FzfNormal'],
"     \ 'bg':         ['bg', 'FzfNormal'],
"     \ 'hl':         ['fg', 'FzfMatch'],
"     \ 'fg+':        ['fg', 'FzfSelected'],
"     \ 'bg+':        ['bg', 'FzfSelected'],
"     \ 'hl+':        ['fg', 'FzfMatchSelected'],
"     \ 'info':       ['fg', 'Comment'],
"     \ 'border':     ['fg', 'FzfBorder'],
"     \ 'prompt':     ['fg', 'FzfTitle'],
"     \ 'pointer':    ['fg', 'FzfTitle'],
"     \ 'marker':     ['fg', 'MoreMsg'],
"     \ 'spinner':    ['fg', 'MoreMsg'],
"     \ 'header':     ['fg', 'Comment']
"     \ }
