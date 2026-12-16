" Show diagnostics as virtual text
autocmd User LspSetup call LspOptionsSet(#{showDiagWithVirtualText: v:true})

" Register language servers
autocmd User LspSetup call LspAddServer([
\   #{
\     name: 'vtsls',
\     filetype: ['javascript', 'javascriptreact', 'typescript', 'typescriptreact'],
\     path: 'vtsls',
\     args: ['--stdio'],
\     rootSearch: ['tsconfig.json', 'jsconfig.json', 'package.json', '.git/'],
\     workspaceConfig: #{vtsls: #{autoUseWorkspaceTsdk: v:true}},
\   },
\   #{
\     name: 'jsonls',
\     filetype: ['json', 'jsonc'],
\     path: 'vscode-json-language-server',
\     args: ['--stdio'],
\   },
\ ])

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
