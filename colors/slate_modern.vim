" Name:          slate_modern.vim
" Description:   A low-glare, modern evolution of Vim 8.0's 'slate'
" Compatibility: Vim 8.0+ (256-color terminals & TrueColor 'termguicolors')

set background=dark
hi clear
if exists("syntax_on")
    syntax reset
endif

let g:colors_name = "slate_modern"

" Color Palette: [gui_hex, cterm_256]
let s:p = {
      \ 'bg':           ['#262626', '235'],
      \ 'bg_alt':       ['#303030', '236'],
      \ 'bg_highlight': ['#3a3a3a', '237'],
      \ 'bg_subtle':    ['#444444', '238'],
      \ 'bg_visual':    ['#4e4e4e', '239'],
      \ 'fg':           ['#d0d0d0', '252'],
      \ 'fg_dim':       ['#6c6c6c', '242'],
      \ 'fg_muted':     ['#808080', '244'],
      \ 'fg_operator':  ['#bcbcbc', '250'],
      \ 'doc_comment':  ['#a89984', '144'],
      \ 'red':          ['#ff5f5f', '203'],
      \ 'orange':       ['#ffaf5f', '215'],
      \ 'peach':        ['#ffaf87', '216'],
      \ 'yellow':       ['#ffd787', '222'],
      \ 'green':        ['#87d787', '114'],
      \ 'cyan':         ['#87d7ff', '117'],
      \ 'blue':         ['#87afff', '111'],
      \ 'slate_blue':   ['#87afd7', '110'],
      \ 'purple':       ['#d787ff', '177'],
      \ 'lavender':     ['#d7afff', '183'],
      \ 'none':         ['NONE',    'NONE'],
      \ }

" Helper function compatible with Vim 8.0
function! s:hi(group, fg, bg, attr, ...) abort
	let l:sp  = a:0 >= 1 ? ' guisp=' . a:1[0] : ''
    let l:cmd = 'hi ' . a:group
    let l:cmd .= ' guifg=' . a:fg[0] . ' ctermfg=' . a:fg[1]
    let l:cmd .= ' guibg=' . a:bg[0] . ' ctermbg=' . a:bg[1]
    let l:cmd .= ' gui='   . a:attr  . ' cterm='   . a:attr
    execute l:cmd
endfunction

" Base & Cursor
call s:hi('Normal',       s:p.fg,         s:p.bg,           'NONE')
call s:hi('CursorLine',   s:p.none,       s:p.bg_alt,       'NONE')
call s:hi('CursorLineNr', s:p.slate_blue, s:p.bg_alt,       'bold')
call s:hi('CursorColumn', s:p.none,       s:p.bg_alt,       'NONE')
call s:hi('ColorColumn',  s:p.none,       s:p.bg_alt,       'NONE')

" Gutters & Folds
call s:hi('LineNr',       s:p.fg_muted,   s:p.bg_alt,       'NONE')
call s:hi('SignColumn',   s:p.fg_muted,   s:p.bg_alt,       'NONE')
call s:hi('FoldColumn',   s:p.fg_dim,     s:p.bg_alt,       'NONE')
call s:hi('Folded',       s:p.slate_blue, s:p.bg_alt,       'italic')

" Selection, Search, & Matching
call s:hi('Visual',       s:p.none,       s:p.bg_visual,    'NONE')
call s:hi('Search',       s:p.yellow,     s:p.bg_visual,    'bold')
call s:hi('IncSearch',    s:p.bg,         s:p.orange,       'bold')
call s:hi('MatchParen',   s:p.yellow,     s:p.bg_visual,    'bold')

" Splits, Statusline, & Tabs
call s:hi('VertSplit',    s:p.bg,  s:p.bg,           'NONE')
call s:hi('StatusLine',   s:p.slate_blue, s:p.bg_alt,       'bold')
call s:hi('StatusLineNC', s:p.fg_muted,   s:p.bg_alt,       'NONE')
call s:hi('TabLine',      s:p.fg_muted,   s:p.bg_alt,       'NONE')
call s:hi('TabLineFill',  s:p.bg_alt,     s:p.bg_alt,       'NONE')
call s:hi('TabLineSel',   s:p.slate_blue, s:p.bg,           'bold')
call s:hi('QuickFixLine', s:p.none,       s:p.bg_highlight, 'bold')

" Popup Menus & Completion
call s:hi('Pmenu',        s:p.fg,         s:p.bg_highlight, 'NONE')
call s:hi('PmenuSel',     s:p.bg,         s:p.slate_blue,   'bold')
call s:hi('PmenuSbar',    s:p.none,       s:p.bg_alt,       'NONE')
call s:hi('PmenuThumb',   s:p.none,       s:p.fg_dim,       'NONE')
call s:hi('WildMenu',     s:p.bg,         s:p.yellow,       'bold')

" Messages & Prompts
call s:hi('ErrorMsg',     s:p.red,        s:p.none,         'bold')
call s:hi('WarningMsg',   s:p.orange,     s:p.none,         'bold')
call s:hi('ModeMsg',      s:p.slate_blue, s:p.none,         'bold')
call s:hi('MoreMsg',      s:p.green,      s:p.none,         'bold')
call s:hi('Question',     s:p.cyan,       s:p.none,         'bold')

" Invisible Characters, Titles, & Directories
call s:hi('NonText',      s:p.fg_dim,     s:p.none,         'NONE')
call s:hi('EndOfBuffer',  s:p.bg,         s:p.bg,           'NONE')
call s:hi('SpecialKey',   s:p.fg_dim,     s:p.none,         'NONE')
call s:hi('Directory',    s:p.slate_blue, s:p.none,         'bold')
call s:hi('Title',        s:p.yellow,     s:p.none,         'bold')

" Spelling
call s:hi('SpellBad',     s:p.none,       s:p.none,         'underline', s:p.red)
call s:hi('SpellCap',     s:p.none,       s:p.none,         'underline', s:p.blue)
call s:hi('SpellRare',    s:p.none,       s:p.none,         'underline', s:p.purple)
call s:hi('SpellLocal',   s:p.none,       s:p.none,         'underline', s:p.cyan)

" Comments & Literals
call s:hi('Comment',      s:p.fg_muted,    s:p.none, 'italic')
call s:hi('Constant',     s:p.peach,       s:p.none, 'NONE')
call s:hi('String',       s:p.green,       s:p.none, 'NONE')
call s:hi('Character',    s:p.green,       s:p.none, 'NONE')
call s:hi('Number',       s:p.peach,       s:p.none, 'NONE')
call s:hi('Boolean',      s:p.peach,       s:p.none, 'NONE')

" Identifiers & Functions
call s:hi('Identifier',   s:p.cyan,        s:p.none, 'NONE')
call s:hi('Function',     s:p.blue,        s:p.none, 'NONE')

" Keywords & Operators
call s:hi('Statement',    s:p.yellow,      s:p.none, 'NONE')
call s:hi('Conditional',  s:p.yellow,      s:p.none, 'NONE')
call s:hi('Repeat',       s:p.yellow,      s:p.none, 'NONE')
call s:hi('Keyword',      s:p.yellow,      s:p.none, 'NONE')
call s:hi('Operator',     s:p.fg_operator, s:p.none, 'NONE')

" Preprocessor & Types
call s:hi('PreProc',      s:p.purple,      s:p.none, 'NONE')
call s:hi('Include',      s:p.purple,      s:p.none, 'NONE')
call s:hi('Define',       s:p.purple,      s:p.none, 'NONE')
call s:hi('Macro',        s:p.purple,      s:p.none, 'NONE')
call s:hi('Type',         s:p.slate_blue,  s:p.none, 'NONE')
call s:hi('StorageClass', s:p.slate_blue,  s:p.none, 'NONE')
call s:hi('Structure',    s:p.slate_blue,  s:p.none, 'NONE')

" Special, Errors, & Todos
call s:hi('Special',      s:p.lavender,    s:p.none, 'NONE')
call s:hi('Error',        s:p.red,         s:p.none, 'bold')
call s:hi('Todo',         s:p.orange,      s:p.none, 'bold')

" Diff & Diagnostics
call s:hi('DiffAdd',      s:p.green,  s:p.bg_alt,    'NONE')
call s:hi('DiffChange',   s:p.yellow, s:p.bg_alt,    'NONE')
call s:hi('DiffDelete',   s:p.red,    s:p.bg_alt,    'NONE')
call s:hi('DiffText',     s:p.cyan,   s:p.bg_subtle, 'bold')

" Netrw
call s:hi('netrwDir',      s:p.slate_blue, s:p.none, 'bold')
call s:hi('netrwClassify', s:p.fg_muted,   s:p.none, 'NONE')
call s:hi('netrwExe',      s:p.green,      s:p.none, 'bold')
call s:hi('netrwSymLink',  s:p.purple,     s:p.none, 'NONE')
call s:hi('netrwTreeBar',  s:p.bg_subtle,  s:p.none, 'NONE')
call s:hi('netrwPlain',    s:p.fg,         s:p.none, 'NONE')
call s:hi('netrwList',     s:p.yellow,     s:p.none, 'NONE')
call s:hi('netrwVersion',  s:p.fg_muted,   s:p.none, 'NONE')
call s:hi('netrwHelpCmd',  s:p.cyan,       s:p.none, 'NONE')

" Rust Doc Comments
call s:hi('SpecialComment',           s:p.doc_comment, s:p.none, 'italic')
call s:hi('rustCommentLineDoc',       s:p.doc_comment, s:p.none, 'italic')
call s:hi('rustCommentBlockDoc',      s:p.doc_comment, s:p.none, 'italic')
call s:hi('rustCommentLineDocLeader', s:p.doc_comment, s:p.none, 'italic')
call s:hi('rustCommentBlockDocStar',  s:p.doc_comment, s:p.none, 'italic')

" vim-lsp Gutter Signs
call s:hi('LspErrorText',       s:p.red,        s:p.bg_alt, 'bold')
call s:hi('LspWarningText',     s:p.orange,     s:p.bg_alt, 'bold')
call s:hi('LspInformationText', s:p.cyan,       s:p.bg_alt, 'bold')
call s:hi('LspHintText',        s:p.slate_blue, s:p.bg_alt, 'bold')
call s:hi('LspCodeActionText',  s:p.yellow,     s:p.bg_alt, 'bold')

" vim-lsp In-Buffer Diagnostic Highlights
call s:hi('LspErrorHighlight',         s:p.none,       s:p.none,   'underline', s:p.red)
call s:hi('LspWarningHighlight',       s:p.none,       s:p.none,   'underline', s:p.orange)
call s:hi('LspInformationHighlight',   s:p.none,       s:p.none,   'underline', s:p.cyan)
call s:hi('LspHintHighlight',          s:p.none,       s:p.none,   'underline', s:p.slate_blue)

" vim-lsp Virtual Text Diagnostics
call s:hi('LspErrorVirtualText',       s:p.red,        s:p.none, 'italic')
call s:hi('LspWarningVirtualText',     s:p.orange,     s:p.none, 'italic')
call s:hi('LspInformationVirtualText', s:p.cyan,       s:p.none, 'italic')
call s:hi('LspHintVirtualText',        s:p.slate_blue, s:p.none, 'italic')

" vim-lsp Inlay Hints
call s:hi('lspInlayHintsType',      s:p.fg_dim, s:p.none, 'NONE')
call s:hi('lspInlayHintsParameter', s:p.fg_dim, s:p.none, 'NONE')

" Terminal ANSI Colors (Vim 8.0+ :terminal)
if exists('*term_setansicolors')
  let g:terminal_ansi_colors = [
        \ s:p.bg_alt[0],
        \ s:p.red[0],
        \ s:p.green[0],
        \ s:p.yellow[0],
        \ s:p.slate_blue[0],
        \ s:p.purple[0],
        \ s:p.cyan[0],
        \ s:p.fg_operator[0],
        \ s:p.fg_muted[0],
        \ s:p.orange[0],
        \ s:p.green[0],
        \ s:p.peach[0],
        \ s:p.blue[0],
        \ s:p.lavender[0],
        \ s:p.cyan[0],
        \ s:p.fg[0],
        \ ]
endif

" Cleanup helper and palette variables from script memory
delfunction s:hi
unlet s:p
