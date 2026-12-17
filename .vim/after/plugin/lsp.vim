" Show diagnostics as virtual text
" Sync incrementally because vtsls crashes on a full-text didChange
" for files opened after startup (needs diff(), so not Apple's Vim)
autocmd User LspSetup call LspOptionsSet(#{
\   showDiagWithVirtualText: v:true,
\   incrementalSync: v:true,
\ })

" Search for these files to find the root and to start eslint only in projects that use it
let s:eslint_config_files = ['eslint.config.js', 'eslint.config.cjs', 'eslint.config.mjs', 'eslint.config.ts', 'eslint.config.mts', 'eslint.config.cts']

" Accept CloudFormation tags because the parser flags unknown tags
let s:cloudformation_tags = [
\   '!Ref scalar',
\   '!Sub scalar',
\   '!GetAtt scalar',
\   '!ImportValue scalar',
\   '!Join sequence',
\   '!Select sequence',
\   '!If sequence',
\ ]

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
\     name: 'eslint',
\     filetype: ['javascript', 'javascriptreact', 'typescript', 'typescriptreact'],
\     path: 'vscode-eslint-language-server',
\     args: ['--stdio'],
\     rootSearch: s:eslint_config_files,
\     runIfSearch: s:eslint_config_files,
\     workspaceConfig: #{
\       validate: 'on',
\       experimental: {},
\       run: 'onType',
\       rulesCustomizations: [],
\       problems: #{shortenToSingleLine: v:false},
\       codeActionOnSave: #{enable: v:false, mode: 'all'},
\       codeAction: #{
\         disableRuleComment: #{enable: v:true, location: 'separateLine'},
\         showDocumentation: #{enable: v:true},
\       },
\       nodePath: '',
\       workingDirectory: #{mode: 'auto'},
\     },
\   },
\   #{
\     name: 'yamlls',
\     filetype: ['yaml'],
\     path: 'yaml-language-server',
\     args: ['--stdio'],
\     rootSearch: ['.git/'],
\     workspaceConfig: #{
\       yaml: #{
\         schemaStore: #{enable: v:true},
\         format: #{enable: v:true},
\         customTags: s:cloudformation_tags,
\       },
\     },
\   },
\   #{
\     name: 'jsonls',
\     filetype: ['json', 'jsonc'],
\     path: 'vscode-json-language-server',
\     args: ['--stdio'],
\   },
\   #{
\     name: 'marksman',
\     filetype: ['markdown'],
\     path: 'marksman',
\     args: ['server'],
\     rootSearch: ['.marksman.toml', '.git/'],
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
