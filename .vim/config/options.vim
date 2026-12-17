" Define leader before keymaps because they read it
let mapleader = ' '

" Nvim defaults that Vim lacks
filetype plugin indent on
set autoindent
set backspace=indent,eol,start
set hidden
set incsearch
set hlsearch
set wildmenu
set ttimeout
set ttimeoutlen=50

" Appearance
set number
set relativenumber
set nowrap
set signcolumn=yes
set scrolloff=8
set laststatus=0
set cursorline

" Indentation
set tabstop=4
set shiftwidth=4
set expandtab
set smartindent
set formatoptions+=r

" Window and input behavior
set mouse=
set splitright
set splitbelow
" Use unnamed because macOS Vim has no unnamedplus
set clipboard=unnamed

" Search behavior
set ignorecase
set smartcase

" Spell checking
set spelllang=en_us

" Completion behavior
set completeopt=menu,menuone,noselect

" File and command behavior
set path+=**
set wildignore+=*/node_modules/*
set wildmode=longest:full,full
set noswapfile
set shortmess+=WI

" Treat .h files as C
let g:c_syntax_for_h = 1

" Use the NFA regex engine because the auto engine
" makes macOS Vim's typescript syntax exceed redrawtime
set regexpengine=2

" Refresh git signs
set updatetime=300

" Define git keymaps
let g:gitgutter_map_keys = 0
