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

" Attach LSP keymaps in enabled buffers
function! s:attach_lsp_keymaps() abort
	setlocal omnifunc=lsp#complete
	
	nmap <buffer> gd         <plug>(lsp-definition)
	nmap <buffer> gr         <plug>(lsp-references)
	nmap <buffer> gi         <plug>(lsp-implementation)
	nmap <buffer> gt         <plug>(lsp-type-definition)
	nmap <buffer> K          <plug>(lsp-hover)
	nmap <buffer> <leader>k  :LspHover --ui=preview<CR>
	nmap <buffer> <leader>r  <plug>(lsp-rename)
	nmap <buffer> <leader>ca <plug>(lsp-code-action)
	nmap <buffer> <leader>f  <plug>(lsp-document-format)
	nmap <buffer> [g         <plug>(lsp-previous-diagnostic)
	nmap <buffer> ]g         <plug>(lsp-next-diagnostic)
endfunction

augroup lsp_install
  autocmd!
  autocmd User lsp_buffer_enabled call s:attach_lsp_keymaps()
augroup END

" Style LSP popups
function! s:style_popup() abort
	if exists('*popup_list')
		for l:winid in popup_list()
			call popup_setoptions(l:winid, {
				\ 'border': [0, 0, 0, 0],
				\ 'padding': [0, 1, 0, 1],
				\ })
		endfor
	endif
endfunction

augroup popup_style
	autocmd!
	autocmd User lsp_float_opened call s:style_popup()
augroup END
