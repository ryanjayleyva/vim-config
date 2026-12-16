" Truecolor escapes for tmux and screen
if &term =~# '^\%(tmux\|screen\)'
  let &t_8f = "\<Esc>[38;2;%lu;%lu;%lum"
  let &t_8b = "\<Esc>[48;2;%lu;%lu;%lum"
endif
set termguicolors

" Colorscheme
syntax on
colorscheme default

" Apply background last because the colorscheme resets it
set background=dark
