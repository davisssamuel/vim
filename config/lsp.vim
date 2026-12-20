" Style virtual text
let g:lsp_diagnostics_virtual_text_align = 'below'
let g:lsp_diagnostics_virtual_text_wrap  = 'truncate'
let g:lsp_diagnostics_virtual_text_padding_left = 2

" Enable inlay hints
let g:lsp_inlay_hints_enabled = 1

" Format gutter signs
let g:lsp_diagnostics_signs_error       = {'text': 'E>'}
let g:lsp_diagnostics_signs_warning     = {'text': 'W>'}
let g:lsp_diagnostics_signs_information = {'text': 'I>'}
let g:lsp_diagnostics_signs_hint        = {'text': 'H>'}

" Hide code action gutter signs
" let g:lsp_document_code_action_signs_hint = {'text': 'A'}
let g:lsp_document_code_action_signs_enabled = 0

" Open completion popup immediately
let g:asyncomplete_popup_delay = -1

" Disable automatic documentation popups
let g:lsp_completion_documentation_enabled = 0

" Disable automatic function signature popups
let g:lsp_signature_help_enabled = 0

" Disable floating hover popup
let g:lsp_hover_ui = 'preview'
let g:lsp_preview_float = 0

" Keymaps for navigating completion popup menu
inoremap <expr> <Tab>   pumvisible() ? "\<C-n>" : "\<Tab>"
inoremap <expr> <S-Tab> pumvisible() ? "\<C-p>" : "\<S-Tab>"
inoremap <expr> <CR>    pumvisible() ? asyncomplete#close_popup() : "\<CR>"

" Keymaps for navigating LSP hover/diagnostic popup
nnoremap <expr> <C-f> exists('*lsp#scroll') ? lsp#scroll(+4) : "\<C-f>"
nnoremap <expr> <C-b> exists('*lsp#scroll') ? lsp#scroll(-4) : "\<C-b>"

" Attach LSP keymaps in enabled buffers
function! s:attach_lsp_keymaps() abort
	setlocal omnifunc=lsp#complete

	nmap <buffer> gd         <plug>(lsp-definition)
	nmap <buffer> gr         <plug>(lsp-references)
	nmap <buffer> gi         <plug>(lsp-implementation)
	nmap <buffer> gt         <plug>(lsp-type-definition)
	nmap <buffer> K          <plug>(lsp-hover)
	nmap <buffer> <leader>h  <plug>(lsp-signature-help)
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

" Fix `Ctrl+K` keymap to close LSP previews
function! s:close_lsp_preview() abort
    if exists('*popup_clear')
        call popup_clear()
    endif
    pclose
endfunction

nnoremap <silent> <C-k> :call <SID>close_lsp_preview()<CR>

" Fix `Shift+K` keymap in LSP previews
function! s:hover_or_keyword() abort
	if &previewwindow
		return
	endif
	if !empty(lsp#get_allowed_servers())
		LspHover
	else
		normal! K
	endif
endfunction

nnoremap <silent> K :call <SID>hover_or_keyword()<CR>

" Register rust-analyzer
if executable('rust-analyzer')
    au User lsp_setup call lsp#register_server({
		\ 'name': 'rust-analyzer',
		\ 'cmd': {server_info -> ['rust-analyzer']},
		\ 'allowlist': ['rust'],
		\ 'initialization_options': {
        \     'rustfmt': {
        \         'extraArgs': ['+nightly']
        \     }
        \ },
        \ 'workspace_config': {
        \     'rust-analyzer': {
        \         'rustfmt': {
        \             'extraArgs': ['+nightly']
        \         }
        \     }
        \ }
		\ })
endif

" Register taplo
if executable('taplo')
    au User lsp_setup call lsp#register_server({
        \ 'name': 'taplo',
        \ 'cmd': {server_info->['taplo', 'lsp', 'stdio']},
        \ 'allowlist': ['toml'],
        \ 'workspace_config': {},
        \ })
endif
