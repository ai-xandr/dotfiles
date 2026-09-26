set nocompatible
filetype plugin indent on
syntax on

set encoding=utf-8
set fileencoding=utf-8
set fileencodings=utf-8,cp1251,latin1

set tabstop=4
set shiftwidth=4
set softtabstop=4
set expandtab
set autoindent

set number
set relativenumber
set mouse=

set ignorecase
set smartcase
set hlsearch
set incsearch
set fixendofline
set backspace=indent,eol,start

set clipboard=unnamedplus
set undofile

if !isdirectory($HOME . '/.vim/undo')
    call mkdir($HOME . '/.vim/undo', 'p')
endif
set undodir=~/.vim/undo//

if !isdirectory($HOME . '/.vim/swap')
    call mkdir($HOME . '/.vim/swap', 'p')
endif
set directory=~/.vim/swap//

inoremap jj <Esc>

set langmap=ФИСВУАПРШОЛДЬТЩЗЙКЫЕГМЦЧНЯ;ABCDEFGHIJKLMNOPQRSTUVWXYZ,фисвуапршолдьтщзйкыегмцчня;abcdefghijklmnopqrstuvwxyz