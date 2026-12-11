

let g:python3_host_prog="/usr/bin/python"

filetype on
filetype plugin on
syntax enable
scriptencoding utf-8
"set tags=$HOME/.config/.ctags
set autoread "check for changes
set title
set shada=!,'500,<2000,:200,s100,h
set termguicolors
set nocindent
set clipboard=unnamedplus
set encoding=utf-8
set formatoptions=tcqrn1
set modelines=5
"-------------------line numbers
"set splitright
set t_Co=256
set textwidth=0
set undofile
set undolevels=10000
set undoreload=10000
set updatetime=400
set timeoutlen=500
set ttimeoutlen=0
set showmode
set virtualedit=none
set shiftwidth=2
set softtabstop=2
set tabstop=2
set expandtab
set backspace=2
set guicursor=n:block90,i:ver20
set cul
set nocuc
set cedit=\<C-c>
set signcolumn=auto:4
"set statuscolumn=%@SignFunction@%s%=%T%@NumCb@%l│%T
"set statuscolumn=%@v:lua.GutterSign@%s%=%T%@v:lua.GutterNum@%l\ %T
"set statuscolumn=%@SignCb@%s%=%T%@NumCb@%l│%T
set foldmethod=marker
set foldmarker={{{,}}}
set foldcolumn=1
set sessionoptions=blank,buffers,curdir,help,tabpages,winsize,winpos,terminal,globals
"set viewoptions=cursor,folds
set viewoptions=cursor
set fillchars=fold:\ ,horiz:█,vert:┃
"set fillchars=fold:\ ,horiz:█,vert:░
set background=dark
set scrolloff=5
set cmdwinheight=30 "for cmd history `q:`
"for fennel nfnl
autocmd FileType bash setlocal keywordprg=:Man

