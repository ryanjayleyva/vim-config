augroup config
  autocmd!

  " Spell check prose only
  autocmd FileType gitcommit,markdown,text setlocal spell

  " Highlight yanked text
  autocmd TextYankPost * call s:HighlightYankedText()
augroup END

" Highlight yanked text briefly
function! s:HighlightYankedText() abort
  if v:event.operator !=# 'y'
    return
  endif

  let [start_line, start_column] = getpos("'[")[1:2]
  let [end_line, end_column] = getpos("']")[1:2]

  " Match exact columns for one line, whole lines otherwise
  if v:event.regtype ==# 'v' && start_line == end_line
    let match_pattern = '\%' . start_line . 'l\%>' . (start_column - 1) . 'c\%<' . (end_column + 1) . 'c'
  else
    let match_pattern = '\%>' . (start_line - 1) . 'l\%<' . (end_line + 1) . 'l'
  endif

  let window_id = win_getid()
  let match_id = matchadd('IncSearch', match_pattern)
  call timer_start(150, {-> s:ClearYankHighlight(match_id, window_id)})
endfunction

function! s:ClearYankHighlight(match_id, window_id) abort
  silent! call matchdelete(a:match_id, a:window_id)
endfunction
