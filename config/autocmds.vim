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
