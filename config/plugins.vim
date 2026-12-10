" Virtual text alignment and wrapping 
let g:lsp_diagnostics_virtual_text_align = 'below'
let g:lsp_diagnostics_virtual_text_wrap  = 'truncate'
let g:lsp_diagnostics_virtual_text_padding_left = 2

" Inlay hints
let g:lsp_inlay_hints_enabled = 1

" Gutter signs
let g:lsp_diagnostics_signs_error       = {'text': 'E'}
let g:lsp_diagnostics_signs_warning     = {'text': 'W'}
let g:lsp_diagnostics_signs_information = {'text': 'I'}
let g:lsp_diagnostics_signs_hint        = {'text': 'H'}

" Code actions
" let g:lsp_document_code_action_signs_hint = {'text': 'A'}
let g:lsp_document_code_action_signs_enabled = 0
let g:lsp_code_action_ui = 'float'

" Completions
let g:lsp_completion_documentation_enabled = 0
let g:lsp_signature_help_enabled = 0

" Register rust-analyzer
if executable('rust-analyzer')
	augroup lsp_rust
		autocmd!
		autocmd User lsp_setup call lsp#register_server({
			\ 'name': 'rust-analyzer',
			\ 'cmd': {server_info -> ['rust-analyzer']},
			\ 'allowlist': ['rust'],
			\ })
	augroup END
endif
