" Disable auto comment continuation
augroup disable_auto_comment
	autocmd!
	autocmd FileType * setlocal formatoptions-=c formatoptions-=r formatoptions-=o
augroup END

" Auto resize splits when terminal is resized
augroup resize_splits
	autocmd!
	autocmd VimResized * wincmd =
augroup END

" Auto trim trailing whitespace on save
augroup TrimWhitespace
	autocmd!
	autocmd BufWritePre * :%s/\s\+$//e
augroup END

" Configure text in Markdown and LaTeX buffers
function! s:config_markdown_buf() abort
    setlocal spell
    setlocal wrap
    setlocal linebreak     " Break by word rather than character
    setlocal textwidth=0   " No fixed textwidth for visual wrapping
    setlocal wrapmargin=0  " No fixed wrapmargin for visual wrapping
    
    " Navigate visual lines
    nnoremap <silent> <buffer> <expr> j v:count == 0 ? 'gj' : 'j'
    nnoremap <silent> <buffer> <expr> k v:count == 0 ? 'gk' : 'k'
endfunction

augroup text_file_settings
    autocmd!
    autocmd FileType markdown,tex call s:config_markdown_buf()
augroup END
