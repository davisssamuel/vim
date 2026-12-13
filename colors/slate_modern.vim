" Name:         slate_modern.vim
" Description:  A low-glare, modern evolution of Vim 8.0's 'slate'

set background=dark
hi clear

if exists("syntax_on")
    syntax reset
endif

let g:colors_name = "slate_modern"

" Color Palette: [gui_hex, cterm_256]
let s:bg           = ['#262626', '235']
let s:bg_alt       = ['#303030', '236']
let s:bg_highlight = ['#3a3a3a', '237']
let s:bg_subtle    = ['#444444', '238']
let s:bg_visual    = ['#4e4e4e', '239']
let s:fg           = ['#d0d0d0', '252']
let s:fg_dim       = ['#6c6c6c', '242']
let s:fg_muted     = ['#808080', '244']
let s:fg_operator  = ['#bcbcbc', '250']
let s:doc_comment  = ['#a89984', '144']
let s:red          = ['#ff5f5f', '203']
let s:orange       = ['#ffaf5f', '215']
let s:peach        = ['#ffaf87', '216']
let s:yellow       = ['#ffd787', '222']
let s:green        = ['#87d787', '114']
let s:cyan         = ['#87d7ff', '117']
let s:blue         = ['#87afff', '111']
let s:slate_blue   = ['#87afd7', '110']
let s:purple       = ['#d787ff', '177']
let s:lavender     = ['#d7afff', '183']
let s:none         = ['NONE',    'NONE']

" Helper to highlight from palette 
function! s:hi(group, fg, bg, attr, ...) abort
	let l:sp  = a:0 >= 1 ? ' guisp=' . a:1[0] : ''
    let l:cmd = 'hi ' . a:group
    let l:cmd .= ' guifg=' . a:fg[0] . ' ctermfg=' . a:fg[1]
    let l:cmd .= ' guibg=' . a:bg[0] . ' ctermbg=' . a:bg[1]
    let l:cmd .= ' gui='   . a:attr  . ' cterm='   . a:attr
    execute l:cmd
endfunction

" Base and cursor
call s:hi('Normal',       s:fg,         s:bg,     'NONE')
call s:hi('CursorLine',   s:none,       s:bg_alt, 'NONE')
call s:hi('CursorLineNr', s:slate_blue, s:bg_alt, 'bold')
call s:hi('CursorColumn', s:none,       s:bg_alt, 'NONE')
call s:hi('ColorColumn',  s:none,       s:bg_alt, 'NONE')

" Gutters and folds
call s:hi('LineNr',     s:fg_muted,   s:bg_alt, 'NONE')
call s:hi('SignColumn', s:fg_muted,   s:bg_alt, 'NONE')
call s:hi('FoldColumn', s:fg_dim,     s:bg_alt, 'NONE')
call s:hi('Folded',     s:slate_blue, s:bg_alt, 'italic')

" Selection, search, and matching
call s:hi('Visual',     s:none,   s:bg_visual, 'NONE')
call s:hi('Search',     s:yellow, s:bg_visual, 'bold')
call s:hi('IncSearch',  s:bg,     s:orange,    'bold')
call s:hi('MatchParen', s:yellow, s:bg_visual, 'bold')

" Splits, statusline, and tabs
call s:hi('VertSplit',    s:bg,         s:bg,           'NONE')
call s:hi('StatusLine',   s:slate_blue, s:bg_alt,       'bold')
call s:hi('StatusLineNC', s:fg_muted,   s:bg_alt,       'NONE')
call s:hi('TabLine',      s:fg_muted,   s:bg_alt,       'NONE')
call s:hi('TabLineFill',  s:bg_alt,     s:bg_alt,       'NONE')
call s:hi('TabLineSel',   s:slate_blue, s:bg,           'bold')
call s:hi('QuickFixLine', s:none,       s:bg_highlight, 'bold')

" Popup menus and completion
call s:hi('Pmenu',      s:fg,   s:bg_highlight, 'NONE')
call s:hi('PmenuSel',   s:bg,   s:slate_blue,   'bold')
call s:hi('PmenuSbar',  s:none, s:bg_alt,       'NONE')
call s:hi('PmenuThumb', s:none, s:fg_dim,       'NONE')
call s:hi('WildMenu',   s:bg,   s:yellow,       'bold')

" Messages and prompts
call s:hi('ErrorMsg',   s:red,        s:none, 'bold')
call s:hi('WarningMsg', s:orange,     s:none, 'bold')
call s:hi('ModeMsg',    s:slate_blue, s:none, 'bold')
call s:hi('MoreMsg',    s:green,      s:none, 'bold')
call s:hi('Question',   s:cyan,       s:none, 'bold')

" Invisible characters, titles, and directories
call s:hi('NonText',     s:fg_dim,     s:none, 'NONE')
call s:hi('EndOfBuffer', s:bg,         s:bg,   'NONE')
call s:hi('SpecialKey',  s:fg_dim,     s:none, 'NONE')
call s:hi('Directory',   s:slate_blue, s:none, 'bold')
call s:hi('Title',       s:yellow,     s:none, 'bold')

" Spelling
call s:hi('SpellBad',   s:none, s:none, 'underline', s:red)
call s:hi('SpellCap',   s:none, s:none, 'underline', s:blue)
call s:hi('SpellRare',  s:none, s:none, 'underline', s:purple)
call s:hi('SpellLocal', s:none, s:none, 'underline', s:cyan)

" Comments and literals
call s:hi('Comment',   s:fg_muted, s:none, 'italic')
call s:hi('Constant',  s:peach,    s:none, 'NONE')
call s:hi('String',    s:green,    s:none, 'NONE')
call s:hi('Character', s:green,    s:none, 'NONE')
call s:hi('Number',    s:peach,    s:none, 'NONE')
call s:hi('Boolean',   s:peach,    s:none, 'NONE')

" Identifiers and functions
call s:hi('Identifier', s:cyan, s:none, 'NONE')
call s:hi('Function',   s:blue, s:none, 'NONE')

" Keywords and operators
call s:hi('Statement',   s:yellow,      s:none, 'NONE')
call s:hi('Conditional', s:yellow,      s:none, 'NONE')
call s:hi('Repeat',      s:yellow,      s:none, 'NONE')
call s:hi('Keyword',     s:yellow,      s:none, 'NONE')
call s:hi('Operator',    s:fg_operator, s:none, 'NONE')

" Preprocessor and types
call s:hi('PreProc',      s:purple,     s:none, 'NONE')
call s:hi('Include',      s:purple,     s:none, 'NONE')
call s:hi('Define',       s:purple,     s:none, 'NONE')
call s:hi('Macro',        s:purple,     s:none, 'NONE')
call s:hi('Type',         s:slate_blue, s:none, 'NONE')
call s:hi('StorageClass', s:slate_blue, s:none, 'NONE')
call s:hi('Structure',    s:slate_blue, s:none, 'NONE')

" Special, errors, and todos
call s:hi('Special', s:lavender, s:none, 'NONE')
call s:hi('Error',   s:red,      s:none, 'bold')
call s:hi('Todo',    s:orange,   s:none, 'bold')

" Diff and diagnostics
call s:hi('DiffAdd',    s:green,  s:bg_alt,    'NONE')
call s:hi('DiffChange', s:yellow, s:bg_alt,    'NONE')
call s:hi('DiffDelete', s:red,    s:bg_alt,    'NONE')
call s:hi('DiffText',   s:cyan,   s:bg_subtle, 'bold')

" Netrw
call s:hi('netrwDir',      s:slate_blue, s:none, 'bold')
call s:hi('netrwClassify', s:fg_muted,   s:none, 'NONE')
call s:hi('netrwExe',      s:green,      s:none, 'bold')
call s:hi('netrwSymLink',  s:purple,     s:none, 'NONE')
call s:hi('netrwTreeBar',  s:bg_subtle,  s:none, 'NONE')
call s:hi('netrwPlain',    s:fg,         s:none, 'NONE')
call s:hi('netrwList',     s:yellow,     s:none, 'NONE')
call s:hi('netrwVersion',  s:fg_muted,   s:none, 'NONE')
call s:hi('netrwHelpCmd',  s:cyan,       s:none, 'NONE')

" Rust doc comments
call s:hi('SpecialComment',           s:doc_comment, s:none, 'italic')
call s:hi('rustCommentLineDoc',       s:doc_comment, s:none, 'italic')
call s:hi('rustCommentBlockDoc',      s:doc_comment, s:none, 'italic')
call s:hi('rustCommentLineDocLeader', s:doc_comment, s:none, 'italic')
call s:hi('rustCommentBlockDocStar',  s:doc_comment, s:none, 'italic')

" vim-lsp gutter signs
call s:hi('LspErrorText',       s:red,        s:bg_alt, 'bold')
call s:hi('LspWarningText',     s:orange,     s:bg_alt, 'bold')
call s:hi('LspInformationText', s:cyan,       s:bg_alt, 'bold')
call s:hi('LspHintText',        s:slate_blue, s:bg_alt, 'bold')
call s:hi('LspCodeActionText',  s:yellow,     s:bg_alt, 'bold')

" vim-lsp in-buffer diagnostics
call s:hi('LspErrorHighlight',       s:red,        s:none, 'underline', s:red)
call s:hi('LspWarningHighlight',     s:orange,     s:none, 'underline', s:orange)
call s:hi('LspInformationHighlight', s:cyan,       s:none, 'underline', s:cyan)
call s:hi('LspHintHighlight',        s:slate_blue, s:none, 'underline', s:slate_blue)

" vim-lsp virtual text diagnostics
call s:hi('LspErrorVirtualText',       s:red,        s:none, 'italic')
call s:hi('LspWarningVirtualText',     s:orange,     s:none, 'italic')
call s:hi('LspInformationVirtualText', s:cyan,       s:none, 'italic')
call s:hi('LspHintVirtualText',        s:slate_blue, s:none, 'italic')

" vim-lsp inlay hints
call s:hi('lspInlayHintsType',      s:fg_dim, s:none, 'NONE')
call s:hi('lspInlayHintsParameter', s:fg_dim, s:none, 'NONE')

" Terminal ANSI colors
if exists('*term_setansicolors')
	let g:terminal_ansi_colors = [
        \ s:bg_alt[0],
        \ s:red[0],
        \ s:green[0],
        \ s:yellow[0],
        \ s:slate_blue[0],
        \ s:purple[0],
        \ s:cyan[0],
        \ s:fg_operator[0],
        \ s:fg_muted[0],
        \ s:orange[0],
        \ s:green[0],
        \ s:peach[0],
        \ s:blue[0],
        \ s:lavender[0],
        \ s:cyan[0],
        \ s:fg[0],
        \ ]
endif
