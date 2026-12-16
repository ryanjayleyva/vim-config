" List hidden files, skip .git and installed plugins
let $FZF_DEFAULT_COMMAND = "rg --files --hidden --glob '!.git/' --glob '!plugged/'"

" Find files
nnoremap <leader>ff <Cmd>Files<CR>

" Find buffers
nnoremap <leader>fb <Cmd>Buffers<CR>

" Find help tags
nnoremap <leader>fh <Cmd>Helptags<CR>
