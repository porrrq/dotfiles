call plug#begin()

Plug 'ThunderBoltCODMYT/gruber-darker.vim'
Plug 'altercation/vim-colors-solarized'
Plug 'chakrit/vim-thai-keys'
Plug 'NLKNguyen/papercolor-theme'

call plug#end()

set encoding=utf-8
set renderoptions=type:directx,renmode:5

" enter the current millennium
set nocompatible

" enable syntax and plugins (for netrw)
syntax enable
filetype plugin on 
set lbr!

set relativenumber
set belloff=all
set termguicolors
set nostartofline
set t_Co=256
" set colorcolumn=80
" set spell

" set nowrap
" set textwidth=0
" set wrapmargin=0

set guioptions -=mMTtRr

" Highlighting
set incsearch
set hlsearch

" Indentation. Tabs Only style
set autoindent
set noexpandtab   " Default
set tabstop=2
set shiftwidth=0  " Use value of `tabstop`
set softtabstop=0 " Default
set smarttab      " Optional

colorscheme gruber-darker

" FINDING FILES
" Search down into subfolders
" Provides tab-completion for all file-related tasks
set path+=**
" Display all matching files when we tab complete
set wildmenu

" Fonts
set guifont=DejaVuSansM\ Nerd\ Font\ Mono:h12

" KEY BINDINGS
nnoremap <A-'> :nohl<CR>

" Use Powershell as a shell
set shell=powershell

" Set Default Path
cd ~/Personal/Projects
