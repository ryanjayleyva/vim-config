" Git hunk keymaps, mirroring gitsigns.nvim: gitgutter for hunks, fugitive for the rest

" Fall back to the built-in jumps because diff mode uses ]c and [c
nnoremap <expr> ]c &diff ? ']c' : '<Cmd>GitGutterNextHunk<CR>'
nnoremap <expr> [c &diff ? '[c' : '<Cmd>GitGutterPrevHunk<CR>'

" Stage and reset hunks; the visual forms act on the selected lines
nnoremap <leader>hs <Cmd>GitGutterStageHunk<CR>
nnoremap <leader>hr <Cmd>GitGutterUndoHunk<CR>
xnoremap <leader>hs :GitGutterStageHunk<CR>
xnoremap <leader>hr :GitGutterUndoHunk<CR>

" Stage or reset the whole buffer
nnoremap <leader>hS <Cmd>Gwrite<CR>
nnoremap <leader>hR <Cmd>Gread<CR>

nnoremap <leader>hp <Cmd>GitGutterPreviewHunk<CR>
nnoremap <leader>hb <Cmd>Git blame<CR>
nnoremap <leader>hd <Cmd>Gdiffsplit<CR>

" Select hunks
omap ih <Plug>(GitGutterTextObjectInnerPending)
xmap ih <Plug>(GitGutterTextObjectInnerVisual)
