" Use ALE only for formatting,
" yegappan/lsp handles diagnostics
let g:ale_linters_explicit = 1
let g:ale_fix_on_save = 1

" Prettier resolves the project's local binary
" and prettier.config.ts
let g:ale_fixers = {
\   'javascript': ['prettier'],
\   'typescript': ['prettier'],
\   'svelte': ['prettier'],
\   'markdown': ['prettier'],
\   'json': ['prettier'],
\   'yaml': ['prettier'],
\   'css': ['prettier'],
\   'html': ['prettier'],
\ }
