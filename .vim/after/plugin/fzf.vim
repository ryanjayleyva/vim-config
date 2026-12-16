" List hidden files, skip .git and installed plugins
let $FZF_DEFAULT_COMMAND = "rg --files --hidden --glob '!.git/' --glob '!plugged/'"

" Tall, narrow popup
let g:fzf_layout = { 'window': { 'width': 0.6, 'height': 0.9 } }

" Preview above the results instead of beside them (toggle with ctrl-/)
let g:fzf_preview_window = ['up:50%', 'ctrl-/']

" Re-run ripgrep on every keystroke so fzf shows real matches, not fuzzy ones
function! s:LiveGrep(initial_query, fullscreen) abort
  let ripgrep_command = "rg --column --line-number --no-heading --color=always --smart-case --glob '!.git/' --glob '!plugged/' -- %s || true"
  let initial_search = printf(ripgrep_command, shellescape(a:initial_query))
  let search_on_every_keystroke = printf(ripgrep_command, '{q}')
  let fzf_options = {'options': ['--phony', '--query', a:initial_query, '--bind', 'change:reload:' . search_on_every_keystroke]}
  call fzf#vim#grep(initial_search, fzf#vim#with_preview(fzf_options), a:fullscreen)
endfunction

command! -nargs=* -bang LiveGrep call s:LiveGrep(<q-args>, <bang>0)

" Find files
nnoremap <leader>ff <Cmd>Files<CR>

" Live grep
nnoremap <leader>fg <Cmd>LiveGrep<CR>

" Find buffers
nnoremap <leader>fb <Cmd>Buffers<CR>

" Find help tags
nnoremap <leader>fh <Cmd>Helptags<CR>
