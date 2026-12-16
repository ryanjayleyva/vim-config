" Show diagnostics as virtual text
autocmd User LspSetup call LspOptionsSet(#{showDiagWithVirtualText: v:true})

" Map keys only in buffers with a language server attached
function! s:MapLspKeys() abort
  nnoremap <buffer> K <Cmd>LspHover<CR>
  nnoremap <buffer> gd <Cmd>LspGotoDefinition<CR>
  nnoremap <buffer> grr <Cmd>LspShowReferences<CR>
  nnoremap <buffer> grn <Cmd>LspRename<CR>
  nnoremap <buffer> gra <Cmd>LspCodeAction<CR>
  nnoremap <buffer> [d <Cmd>LspDiag prev<CR>
  nnoremap <buffer> ]d <Cmd>LspDiag next<CR>
endfunction

autocmd User LspAttached call s:MapLspKeys()
